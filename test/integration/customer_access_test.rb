require "test_helper"

class CustomerAccessTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  setup do
    I18n.locale = I18n.default_locale
    category = ProductCategory.create!(title: "분류", enable: true)
    @product = Product.create!(product_category: category, title: "상품", description: "설명", price: 1000, enable: true)
    @user = User.create!(name: "회원", email: "member@example.com", password: "password1")
  end

  test "비회원은 자신이 한 주문들만 볼 수 있다" do
    ids = 2.times.map { place_order }
    ids.each do |id|
      get "/orders/#{id}"
      assert_response :success
    end

    reset!
    get "/orders/#{ids.last}"
    assert_response :not_found
  end

  test "회원은 다른 브라우저에서도 자신의 주문만 볼 수 있다" do
    mine = Order.create!(user: @user, title: "내 주문")
    other = Order.create!(user: User.create!(name: "남", email: "other@example.com", password: "password1"), title: "남의 주문")
    sign_in @user
    get "/orders/#{mine.id}"
    assert_response :success
    get "/orders/#{other.id}"
    assert_response :not_found
  end

  test "주문한 사람도 공개 주소로 주문을 고치거나 지울 수 없다" do
    id = place_order
    get "/orders/#{id}/edit"
    assert_response :not_found
    patch "/orders/#{id}", params: { order: { payment: 1000 } }
    assert_response :not_found
    delete "/orders/#{id}"
    assert_response :not_found
    assert_equal 0, Order.find(id).payment
  end

  test "로그인한 회원의 문의는 회원 정보로 저장된다" do
    sign_in @user
    get "/contacts"
    assert_select "input[name='contact[email]']", 0
    assert_difference "Contact.count", 1 do
      post "/contacts", params: { contact: { name: "사칭", email: "fake@example.com", title: "문의", contact_content_attributes: { content: "내용" } } }
    end
    contact = Contact.last
    assert_redirected_to "/contacts/#{contact.id}"
    assert_equal [@user.id, "회원", "member@example.com"], [contact.user_id, contact.name, contact.email]
  end

  test "주문할 때 금액과 결제 정보를 직접 넣을 수 없다" do
    post "/orders", params: { order: { name: "홍길동", email: "guest@example.com", product_ids: [@product.id], user_id: @user.id,
                                       price: 1, discount: 900, payment: 1000, transaction_date: "2000-01-01" } }
    order = Order.last
    assert_redirected_to "/orders/#{order.id}"
    assert_equal [0, 0, 0, Date.today], [order.price, order.discount, order.payment, order.transaction_date]
    assert_not_equal @user, order.user
  end

  test "이메일 없는 문의는 오류 안내와 함께 폼으로 돌아간다" do
    assert_no_difference ["Contact.count", "User.count"] do
      post "/contacts", params: { contact: { name: "홍길동", email: "", title: "문의", contact_content_attributes: { content: "내용" } } }
    end
    assert_response :unprocessable_content
    assert_select "#error_explanation li"
  end

  private

  def place_order
    post "/orders", params: { order: { name: "홍길동", email: "guest@example.com", product_ids: [@product.id], order_content_attributes: { content: "내용" } } }
    Order.last.id.tap { |id| assert_redirected_to "/orders/#{id}" }
  end
end
