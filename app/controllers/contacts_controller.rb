class ContactsController < ApplicationController
  # 제목은 언어 설정(set_locale) 이후에 정해야 하므로 initialize가 아닌 before_init에서 설정
  def before_init
    @controller_name = t(:menu_contact)
  end
  def index
    @contact = Contact.new

    respond_to do |format|
      format.html # new.html.erb
      format.json { render json: @contact }
    end
  end

  # POST /contanct
  # POST /contanct.json
  def create
    if Rails.env.production?
      unless verify_turnstile
        @contact = Contact.new(contact_params)
        flash.now[:alert] = t(:robot_blocked)
        render :index, status: :unprocessable_content and return
      end
    end

    ActiveRecord::Base.transaction do
      # 로그인한 경우: 폼의 name/email은 무시하고 현재 사용자에 연결
      if user_signed_in?
        user = current_user
      else
        # 비로그인: 폼에서 넘어온 고객 정보만 안전하게 추출
        customer_params = params.require(:contact).permit(:name, :phone, :email)
        name  = customer_params[:name].to_s.strip
        phone  = customer_params[:phone].to_s.strip
        email = customer_params[:email].to_s.strip.downcase


        # 이메일 기준으로 사용자 찾거나 생성
        user = User.find_or_initialize_by(email: email)
        if user.new_record?
          user.name        = name
          user.email       = email
          user.phone       = phone
          user.password    = SecureRandom.base64(12)
          user.save!
        else
          user.update!(name: name) if user.name.blank? && name.present?
        end
      end

      @contact = Contact.new(contact_params)
      @contact.user = user

      if @contact.save
        redirect_to @contact, notice: t(:contact_created)
      else
        render :index, status: :unprocessable_content
      end

    rescue ActiveRecord::RecordInvalid => e
      @contact ||= Contact.new(contact_params)
      @contact.errors.add(:base, e.record.errors.full_messages.to_sentence)
      render :index, status: :unprocessable_content
    end
  end


  private

  # Never trust parameters from the scary internet, only allow the white list through.
  def contact_params
    l_params=params.require(:contact).permit(:name, :title, :email, :enable, contact_content_attributes: [:content])

    if user_signed_in?
      # 로그인하면 폼에 이름과 이메일 칸이 없으므로 회원 정보를 쓴다
      return l_params.merge(user_id: current_user.id, name: current_user.name, email: current_user.email)
    else
      return l_params
    end
  end
end
