class Admin::ProductsController < Admin::AdminController
  include AdminEnableToggle
  before_action :set_product, only: [:show, :edit, :update, :destroy, :toggle_enable]

  # GET /Products
  # GET /Products.json
  def index
    params[:per_page] = 10 unless params[:per_page].present?

    @product_categories = ProductCategory.order(:id)

    if params[:category].present?
      @product_category = ProductCategory.find(params[:category])
    end

    condition = { }

    if @product_category.present?
      condition[:product_category_id] = @product_category.id
    end

    @product_count = Product.where(condition).count
    @products = Product.where(condition).page(params[:page]).per(params[:per_page]).order('id desc')

    respond_to do |format|
      format.html # index.html.erb
      format.json { render json: @products }
    end
  end

  # GET /Products/1
  # GET /Products/1.json
  def show
  end

  # GET /Products/new
  def new
    @product = Product.new(product_category_id: params[:product_category_id])
    @product.build_product_content
  end

  # GET /Products/1/edit
  def edit
    @product.build_product_content unless @product.product_content
  end

  # POST /Products
  # POST /Products.json
  def create
    @product = Product.new(product_params)

    respond_to do |format|
      if @product.save
        format.html { redirect_to admin_product_path(@product), notice: 'product was successfully created.' }
        format.json { render :show, status: :created, location: @product }
      else
        @product.build_product_content unless @product.product_content
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @product.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /Products/1
  # PATCH/PUT /Products/1.json
  def update
    respond_to do |format|
      if @product.update(product_params)
        format.html { redirect_to admin_product_path(@product), notice: 'product was successfully updated.' }
        format.json { render :show, status: :ok, location: @order }
      else
        @product.build_product_content unless @product.product_content

        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @product.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /Products/1
  # DELETE /Products/1.json
  def destroy
    @product.destroy
    respond_to do |format|
      format.html { redirect_to admin_products_url, notice: 'Product was successfully destroyed.' }
      format.json { head :no_content }
    end
  end

  private

  # Use callbacks to share common setup or constraints between actions.
  def set_product
    @product = Product.find(params[:id])
  end

  # Only allow a list of trusted parameters through.
  def product_params
    params.require(:product).permit(:product_category_id, :title, :description, :price, :enable, :use_program, product_content_attributes: [:id, :content])
  end
end
