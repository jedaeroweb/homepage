class OrdersController < ApplicationController
  before_action :set_product, only: [:new, :create]
  before_action :set_order, only: [:show, :edit, :update, :destroy]
  before_action :set_controller_name, only: [:new, :create, :index, :show]

  # GET /orders
  # GET /orders.json
  def index
    @meta_url = orders_canonical_url

    # 숨김 상품/분류는 목록에서 빠지고, 직접 주소로 들어오면 404
    if params[:product].present?
      @product = Product.visible.find(params[:product])
      if @product
        @title = @product.title
        @meta_description = @product.description.presence || ActionController::Base.helpers.strip_tags(@product.product_content&.content.to_s).presence
      end
    else
      if params[:product_category].present?
        category = @product_category = ProductCategory.visible.find(params[:product_category])
        @products = category.products.where(enable: true).includes(:translations).order(:id)
        if category
          @title = category.title
          @meta_description = ActionController::Base.helpers.strip_tags(category.product_category_content&.content.to_s).presence
        end
      else
        @product_categories = ProductCategory.visible.order(:id).includes(:translations, :product_category_content, products: :translations)
      end
    end
  end

  # GET /orders/1
  # GET /orders/1.json
  def show
  end

  # GET /orders/new
  def new
    @order = Order.new
    @order.build_order_content
    # 프로그램 상세 등에서 ?program=ID 로 들어오면 미리 선택
    @order.program_ids = selectable_programs.where(id: params[:program]).ids if params[:program].present? && @product.use_program?
  end

  # GET /orders/1/edit
  def edit
    @order.build_order_content unless @order.order_content
  end

  # POST /orders
  # POST /orders.json
  def create
    if Rails.env.production?
      unless verify_turnstile
        @order = Order.new
        # 다시 쓰지 않도록 적은 내용을 그대로 돌려준다
        @order.build_order_content(content: params.dig(:order, :order_content_attributes, :content))
        @order.program_ids = selectable_programs.where(id: Array(params.dig(:order, :program_ids))).ids
        flash.now[:alert] = t(:robot_blocked)
        render :new, status: :unprocessable_entity and return
      end
    end

    # 주문 자체 파라미터 추출(클라이언트가 보낸 user_id는 사용하지 않음)
    order_attrs = order_params.to_h.deep_symbolize_keys.except(:user_id)
    product_ids = order_attrs.delete(:product_ids)
    # 선택한 프로그램: 공개(보임) 프로그램만, 빈 값/중복 제거
    program_ids = selectable_programs.where(id: Array(order_attrs.delete(:program_ids)).reject(&:blank?)).ids

    ActiveRecord::Base.transaction do
      # 로그인한 경우: 폼의 name/email은 무시하고 현재 사용자에 연결
      if user_signed_in?
        user = current_user
      else


        # 비로그인: 폼에서 넘어온 고객 정보만 안전하게 추출
        customer_params = params.require(:order).permit(:name, :email)
        name  = customer_params[:name].to_s.strip
        email = customer_params[:email].to_s.strip.downcase

        if email.blank?
          @order = Order.new(order_attrs)
          @order.program_ids = program_ids
          @order.errors.add(:base, t(:email_required))
          return render :new, status: :unprocessable_entity
        end

        # 이메일 기준으로 사용자 찾거나 생성
        user = User.find_or_initialize_by(email: email)
        if user.new_record?
          user.name        = name
          user.password    = SecureRandom.base64(12)
          user.save!
        else
          user.update!(name: name) if user.name.blank? && name.present?
        end
      end

      # 4) 주문 생성 + user 연결
      @order = Order.new(order_attrs)
      @order.user = user
      program_ids.each { |program_id| @order.orders_programs.build(program_id: program_id) }

      count = Array(product_ids).size

      @order.title =
        if count <= 1
          @product.title
        else
          t(:order_title_with_more, title: @product.title, count: count - 1)
        end


      Array(product_ids).each do |pid|
        product = Product.visible.find(pid)

        @order.orders_products.build(
          product: product,
          price: product.price
        )
      end

      if @order.save
        redirect_to @order, notice: t(:order_created)
      else
        render :new, status: :unprocessable_entity
      end


    rescue ActiveRecord::RecordInvalid => e
      @order ||= Order.new(order_attrs)
      @order.build_order_content unless @order.order_content
      @order.errors.add(:base, e.record.errors.full_messages.to_sentence)
      render :new, status: :unprocessable_entity
    end
  end



  # PATCH/PUT /orders/1
  # PATCH/PUT /orders/1.json
  def update
    respond_to do |format|
      if @order.update(order_params)
        format.html { redirect_to @order, notice: t(:order_updated) }
        format.json { render :show, status: :ok, location: @order }
      else
        format.html { render :edit }
        format.json { render json: @order.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /orders/1
  # DELETE /orders/1.json
  def destroy
    @order.destroy
    respond_to do |format|
      format.html { redirect_to orders_url, notice: t(:order_destroyed) }
      format.json { head :no_content }
    end
  end


  private

  # Use callbacks to share common setup or constraints between actions.
  def set_order
    @order = Order.find(params[:id])
  end

  def order_params
    # 주의: user_id는 서버에서만 설정합니다(스푸핑 방지).
    params.require(:order).permit(
      :user_id, :transaction_date, :price, :discount, :payment, product_ids: [], program_ids: [], order_content_attributes: [:id, :content]
    )
  end

  def set_product
    product_id =
      params[:product].presence ||
      Array(params.dig(:order, :product_ids)).first

    @product = Product.visible.find(product_id)
  rescue ActiveRecord::RecordNotFound, ArgumentError
    redirect_to orders_path, alert: t(:product_not_found)
  end

  # 상품 단건 페이지는 해당 카테고리 페이지를 canonical로 지정
  def orders_canonical_url
    category_id =
      if params[:product_category].present?
        params[:product_category]
      elsif params[:product].present?
        Product.find_by(id: params[:product])&.product_category_id
      end

    category_id ? orders_url(product_category: category_id) : orders_url
  end

  # 신청 폼에서 고를 수 있는 프로그램: 상품이 use_program 일 때만, 공개 중인 것만
  def selectable_programs
    @product&.use_program? ? Program.visible : Program.none
  end
  helper_method :selectable_programs

  def set_controller_name
    @controller_name = t(:menu_order)
  end
end
