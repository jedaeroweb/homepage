# 로그인 상태. 관리자와 회원은 쿠키가 달라 서로 영향을 주지 않는다
module Authentication
  extend ActiveSupport::Concern

  included do
    helper_method :current_admin, :admin_signed_in?, :current_user, :user_signed_in?
  end

  private

  def current_admin = signed_in_record(Admin)
  def current_user = signed_in_record(User)
  def admin_signed_in? = current_admin.present?
  def user_signed_in? = current_user.present?

  def authenticate_admin!
    redirect_to new_admin_session_path unless admin_signed_in?
  end

  def signed_in_record(model)
    @signed_in_records ||= {}
    @signed_in_records.fetch(model.name) { |name| @signed_in_records[name] = resume_session(model) }
  end

  def resume_session(model)
    id = cookies.signed[session_cookie(model)]
    login = Session.active.find_by(id: id, authenticatable_type: model.name) if id
    login&.keep_alive
    login&.authenticatable
  end

  def start_new_session_for(record, remember: false)
    renew_browser_session
    login = record.sessions.create!(ip_address: request.remote_ip, user_agent: request.user_agent.to_s.first(255), remember: remember)
    cookies.signed[session_cookie(record.class)] = {
      value: login.id, httponly: true, same_site: :lax, expires: (Session::REMEMBER_FOR.from_now if remember)
    }
    (@signed_in_records ||= {})[record.class.name] = record
  end

  def terminate_session(model)
    Session.where(id: cookies.signed[session_cookie(model)], authenticatable_type: model.name).delete_all
    cookies.delete(session_cookie(model))
    @signed_in_records&.delete(model.name)
    reset_session
  end

  # 세션 고정 공격을 막기 위해 세션을 새로 만들고, 언어와 비회원 주문 내역만 옮긴다
  def renew_browser_session
    kept = { locale: session[:locale], order_ids: session[:order_ids] }.compact
    reset_session
    kept.each { |key, value| session[key] = value }
  end

  def session_cookie(model) = :"#{model.model_name.singular}_session_id"
end
