require "test_helper"

# 주요 화면이 오류 없이 열리고 핵심 흐름이 동작하는지만 확인하는 테스트
class SmokeTest < ActionDispatch::IntegrationTest
  setup do
    # 요청이 바꾼 locale이 다음 테스트로 새면 번역 컬럼이 다른 언어로 저장된다
    I18n.locale = I18n.default_locale
    @category = ProductCategory.create!(title: "분류", enable: true)
    @product = Product.create!(product_category: @category, title: "상품", description: "설명", price: 1000, enable: true)
  end

  test "공개 페이지가 열린다" do
    %w[/ /en /ja /ch /es /faqs /contacts /intro /intro/service /programs /orders /reports /sitemap].each do |path|
      get path
      assert_response :success, path
    end
  end

  test "상품과 주문 화면이 열린다" do
    ["/orders?product=#{@product.id}", "/orders?product_category=#{@category.id}", "/orders/new?product=#{@product.id}"].each do |path|
      get path
      assert_response :success, path
    end
  end

  test "컨트롤러가 없는 라우트는 404" do
    get "/accounts"
    assert_response :not_found
  end

  test "비로그인 사용자가 문의를 남긴다" do
    assert_difference ["Contact.count", "User.count"], 1 do
      post "/contacts", params: { contact: { name: "홍길동", email: "a@example.com", title: "문의", contact_content_attributes: { content: "내용" } } }
    end
    follow_redirect!
    assert_response :success
  end

  test "비로그인 사용자가 주문한다" do
    assert_difference ["Order.count", "OrdersProduct.count"], 1 do
      post "/orders", params: { order: { name: "홍길동", email: "b@example.com", product_ids: [@product.id], order_content_attributes: { content: "내용" } } }
    end
    follow_redirect!
    assert_response :success
  end

  test "관리자 화면은 로그인이 필요하다" do
    get "/admin"
    assert_redirected_to "/admins/login"
  end

  test "관리자가 로그인해 목록을 보고 상품을 토글/삭제한다" do
    role = Role.create!(title: "관리자", role: "administrator")
    admin = Admin.create!(email: "admin@example.com", name: "관리자", password: "password1")
    RoleAdmin.create!(role: role, admin: admin)

    post "/admins/login", params: { admin: { email: admin.email, password: "password1" } }
    assert_redirected_to "/admin"

    %w[/admin /admin/contacts /admin/users /admin/product_categories /admin/products /admin/programs /admin/orders /admin/faq_categories /admin/faqs].each do |path|
      get path
      assert_response :success, path
    end

    patch "/admin/products/#{@product.id}/toggle_enable", params: { enable: "0" }
    assert_not @product.reload.enable

    assert_difference("Product.count", -1) { delete "/admin/products/#{@product.id}" }
  end
end
