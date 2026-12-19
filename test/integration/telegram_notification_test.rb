require "test_helper"

class TelegramNotificationTest < ActionDispatch::IntegrationTest
  include ActiveJob::TestHelper

  ENV_KEYS = %w[TELEGRAM_BOT_TOKEN TELEGRAM_CHAT_ID SITE_URL].freeze

  setup do
    I18n.locale = I18n.default_locale
    @original_env = ENV.to_h.slice(*ENV_KEYS)
    ENV.update("TELEGRAM_BOT_TOKEN" => "token", "TELEGRAM_CHAT_ID" => "1", "SITE_URL" => "https://shop.example.com")
    category = ProductCategory.create!(title: "분류", enable: true)
    @product = Product.create!(product_category: category, title: "상품", description: "설명", price: 1000, enable: true, use_program: true)
    @program = Program.create!(title: "테스트 프로그램", description: "설명")

    @sent = sent = []
    @deliver = TelegramNotifier.method(:deliver)
    TelegramNotifier.define_singleton_method(:deliver) { |text| sent << text }
  end

  teardown do
    TelegramNotifier.define_singleton_method(:deliver, @deliver)
    ENV_KEYS.each { |key| ENV[key] = @original_env[key] }
    I18n.locale = I18n.default_locale
  end

  test "문의가 오면 알린다" do
    perform_enqueued_jobs { post_contact }
    assert_equal ["📩 새 문의\n제목: 견적\n이름: 홍길동\nhttps://shop.example.com/admin/contacts/#{Contact.last.id}"], @sent
  end

  test "외국어 화면에서 주문해도 한국어로 알린다" do
    perform_enqueued_jobs { post_order("/en/orders") }
    assert_equal ["🛒 새 주문\n제목: 상품\n이름: 홍길동\n프로그램: 테스트 프로그램\nhttps://shop.example.com/admin/orders/#{Order.last.id}"], @sent
  end

  test "저장되지 않은 문의와 설정이 없는 경우는 알리지 않는다" do
    assert_no_enqueued_jobs(only: TelegramNotificationJob) do
      post_contact(title: "")
      assert_response :unprocessable_content
      ENV["TELEGRAM_CHAT_ID"] = ""
      post_contact
      assert_redirected_to "/contacts/#{Contact.last.id}"
    end
  end

  test "텔레그램 오류가 나도 주문은 접수되고 세 번까지만 시도한다" do
    attempts = 0
    TelegramNotifier.define_singleton_method(:deliver) { |_| attempts += 1; raise TelegramNotifier::Error, "HTTP 500" }
    perform_enqueued_jobs { post_order("/orders") }
    assert_redirected_to "/orders/#{Order.last.id}"
    assert_equal 3, attempts
  end

  private

  def post_contact(title: "견적")
    post "/contacts", params: { contact: { name: "홍길동", email: "a@example.com", title: title, contact_content_attributes: { content: "내용" } } }
  end

  def post_order(path)
    post path, params: { order: { name: "홍길동", email: "b@example.com", product_ids: [@product.id], program_ids: [@program.id], order_content_attributes: { content: "내용" } } }
  end
end
