require "ipaddr"

class Admins::SessionsController < ApplicationController
  layout 'admin/login'

  before_action :redirect_signed_in_admin, only: [:new, :create]
  rate_limit to: 10, within: 3.minutes, only: :create,
             with: -> { redirect_to new_admin_session_path, alert: t("authentication.too_many_attempts") }

  def new
  end

  def create
    login = params.expect(admin: [:email, :password, :remember_me])
    @email = login[:email].to_s

    if (admin = Admin.authenticate_by(email: @email, password: login[:password].to_s))
      start_new_session_for(admin, remember: login[:remember_me] == "1")
      AdminLoginLog.create!(admin_id: admin.id, client_ip: IPAddr.new(request.remote_ip).to_i)
      redirect_to admin_root_path, notice: t("authentication.signed_in")
    else
      flash.now[:alert] = t("authentication.invalid")
      render :new, status: :unprocessable_content
    end
  end

  def destroy
    terminate_session(Admin)
    locale = I18n.locale unless I18n.locale == I18n.default_locale
    redirect_to new_admin_session_path(locale: locale), notice: t("authentication.signed_out"), status: :see_other
  end

  private

  def redirect_signed_in_admin
    redirect_to admin_root_path if admin_signed_in?
  end
end
