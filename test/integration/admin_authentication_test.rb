require "test_helper"

class AdminAuthenticationTest < ActionDispatch::IntegrationTest
  setup do
    I18n.locale = I18n.default_locale
    @admin = Admin.create!(email: "admin@example.com", name: "관리자", password: "password1")
  end

  test "이메일 대소문자와 공백을 무시하고 로그인하며 기록을 남긴다" do
    assert_difference ["AdminLoginLog.count", "Session.count"], 1 do
      log_in email: " Admin@Example.com "
    end
    assert_redirected_to "/admin"
    get "/admin"
    assert_response :success
    get "/admins/login"
    assert_redirected_to "/admin"
  end

  test "비밀번호나 이메일이 틀리면 같은 안내와 함께 로그인 화면이 다시 나온다" do
    [{ password: "wrong" }, { password: "" }, { email: "none@example.com" }].each do |wrong|
      log_in(**wrong)
      assert_response :unprocessable_content
      assert_select "#message-alert", I18n.t("authentication.invalid")
    end
    get "/admin"
    assert_response :not_found
  end

  test "Devise 로 만든 비밀번호로 로그인하면 새 해시로 바뀐다" do
    legacy = BCrypt::Password.create("password1#{PasswordAuthenticatable::LEGACY_PEPPER}", cost: 4).to_s.encode("UTF-8")
    @admin.update_columns(password_digest: legacy)
    log_in password: "wrong"
    assert_response :unprocessable_content
    assert_equal legacy, @admin.reload.password_digest

    log_in
    assert_redirected_to "/admin"
    assert BCrypt::Password.new(@admin.reload.password_digest).is_password?("password1")
    get "/admin"
    assert_response :success
  end

  test "로그아웃하면 예전 쿠키로도 들어갈 수 없다" do
    log_in
    cookie = cookies["admin_session_id"]
    delete "/admins/logout"
    assert_redirected_to "/admins/login"
    cookies["admin_session_id"] = cookie
    get "/admin"
    assert_response :not_found
  end

  test "하루 동안 쓰지 않으면 끊기고 기억하기는 2주 동안 유지된다" do
    log_in
    travel 23.hours
    get "/admin"
    assert_response :success
    travel 23.hours
    get "/admin"
    assert_response :success
    travel 25.hours
    get "/admin"
    assert_response :not_found

    log_in remember_me: "1"
    travel 13.days
    get "/admin"
    assert_response :success
    travel 2.days
    get "/admin"
    assert_response :not_found
  end

  test "회원 로그인으로는 관리자가 될 수 없다" do
    user = User.create!(name: "회원", email: "member@example.com", password: "password1")
    sign_in user
    cookies["admin_session_id"] = cookies["user_session_id"]
    get "/admin"
    assert_response :not_found
  end

  test "내 계정은 현재 비밀번호가 맞아야 바뀌고 비밀번호를 바꾸면 다른 로그인이 끊긴다" do
    get "/admins/edit"
    assert_redirected_to "/admins/login"

    other = @admin.sessions.create!
    log_in
    get "/admins/edit"
    assert_response :success

    patch "/admins", params: { admin: { email: "new@example.com", current_password: "wrong" } }
    assert_response :unprocessable_content
    assert_equal "admin@example.com", @admin.reload.email

    patch "/admins", params: { admin: { name: "새 이름", email: "new@example.com", password: "", password_confirmation: "", current_password: "password1" } }
    assert_redirected_to "/admin"
    assert_equal ["새 이름", "new@example.com"], [@admin.reload.name, @admin.email]
    assert Session.exists?(other.id)

    patch "/admins", params: { admin: { password: "password2", password_confirmation: "password2", current_password: "password1" } }
    assert_redirected_to "/admin"
    assert_not Session.exists?(other.id)
    get "/admin"
    assert_response :success
    assert @admin.reload.authenticate("password2")
  end

  test "로그인 문구가 모든 언어에 있다" do
    I18n.available_locales.each do |locale|
      assert_equal I18n.t("authentication", locale: :ko).keys, I18n.t("authentication", locale: locale, fallback: false).keys, locale
    end
  end

  private

  def log_in(email: @admin.email, password: "password1", **options)
    post "/admins/login", params: { admin: { email: email, password: password, **options } }
  end
end
