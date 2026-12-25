# 로그인한 관리자가 자기 이름, 이메일, 비밀번호를 바꾼다
class Admins::AccountsController < ApplicationController
  layout 'admin/login'

  before_action :authenticate_admin!
  before_action :set_admin

  def edit
  end

  def update
    unless @admin.authenticate(params.dig(:admin, :current_password).to_s)
      flash.now[:alert] = t("authentication.invalid")
      return render :edit, status: :unprocessable_content
    end

    if @admin.update(params.expect(admin: [:name, :email, :password, :password_confirmation]))
      # 비밀번호를 바꾸면 모든 로그인이 끊기므로 지금 브라우저는 다시 로그인시킨다
      start_new_session_for(@admin) if @admin.saved_change_to_password_digest?
      redirect_to admin_root_path, notice: t("authentication.account_updated")
    else
      flash.now[:alert] = @admin.errors.full_messages.to_sentence
      render :edit, status: :unprocessable_content
    end
  end

  private

  def set_admin
    @admin = current_admin
  end
end
