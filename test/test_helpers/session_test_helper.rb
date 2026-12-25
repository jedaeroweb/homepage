module SessionTestHelper
  # 로그인 화면을 거치지 않고 로그인한 상태로 만든다
  def sign_in(record)
    name = "#{record.model_name.singular}_session_id"
    jar = ActionDispatch::TestRequest.create.cookie_jar
    jar.signed[name] = record.sessions.create!.id
    cookies[name] = jar[name]
  end
end

ActiveSupport.on_load(:action_dispatch_integration_test) { include SessionTestHelper }
