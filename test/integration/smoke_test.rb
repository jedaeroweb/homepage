require "test_helper"

# 주요 화면이 오류 없이 열리고 핵심 흐름이 동작하는지만 확인하는 테스트
class SmokeTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  setup do
    # 요청이 바꾼 locale이 다음 테스트로 새면 번역 컬럼이 다른 언어로 저장된다
    I18n.locale = I18n.default_locale
    @category = ProductCategory.create!(title: "분류", enable: true)
    @product = Product.create!(product_category: @category, title: "상품", description: "설명", price: 1000, enable: true)
  end

  test "공개 페이지가 열린다" do
    %w[/ /en /ja /ch /es /faqs /manual /manual/react /contacts /intro /intro/service /programs /orders /reports /sitemap].each do |path|
      get path
      assert_response :success, path
    end
  end

  test "사용법에 fork로 받는 방법이 모든 언어로 나온다" do
    ["", "/en", "/ja", "/ch", "/es"].each do |prefix|
      { "/manual" => %w[homepage], "/manual/react" => %w[numerical_analysis_web parcel_sorter_web] }.each do |path, repos|
        reset!
        get prefix + path
        assert_response :success, prefix + path
        repos.each { |repo| assert_select "#download a[href=?]", "https://github.com/jedaeroweb/#{repo}/fork" }
        assert_select "#download details.manual-fold:not([open]) summary", 1
        assert_select "#download code", { text: /YOUR_ID/, minimum: repos.size }
        assert_select "#deploy code", { text: %r{git merge upstream/main}, count: 1 }
        assert_select ".translation_missing", 0
      end
    end
  end

  test "색인되는 페이지는 h1 하나, 고유한 제목, 공유 이미지를 가진다" do
    faq_category = FaqCategory.create!(title: "설치", enable: true)
    faq = Faq.create!(faq_category: faq_category, title: "설치는 어떻게 하나요?", enable: true)
    program = Program.create!(title: "테스트 프로그램", description: "설명")
    paths = ["/", "/en", "/ja", "/ch", "/es", "/intro", "/intro/service", "/programs", "/programs/#{program.id}", "/faqs", "/faqs/#{faq.id}",
             "/manual", "/manual/react", "/contacts", "/orders", "/orders?product_category=#{@category.id}"]
    titles = paths.map do |path|
      reset!
      I18n.locale = I18n.default_locale
      get path
      assert_response :success, path
      assert_select "h1", { count: 1 }, path
      assert_select "meta[name=robots][content*=noindex]", { count: 0 }, path
      assert_select "meta[property='og:image'][content^=http]", { count: 1 }, path
      assert_select "script:not([src]):not([type]):not([nonce])", { count: 0 }, path
      css_select("title").text
    end
    assert_equal titles.uniq, titles

    get "/faqs/#{faq.id}"
    assert_select "h1", faq.title
  end

  test "번역된 페이지 제목이 모든 언어에 있다" do
    I18n.available_locales.each do |locale|
      assert_equal I18n.t("page_titles", locale: :ko).keys, I18n.t("page_titles", locale: locale, fallback: false).keys, locale
    end
  end

  test "소개 본문이 모든 언어에 같은 구성으로 있다" do
    shape = ->(value) { value.is_a?(Hash) ? value.transform_values(&shape) : value.is_a?(Array) ? value.map(&shape) : value.present? }
    korean = shape.call(I18n.t("intro_page", locale: :ko))
    I18n.available_locales.each do |locale|
      assert_equal korean, shape.call(I18n.t("intro_page", locale: locale, fallback: false)), locale
    end

    { "" => :ko, "/en" => :en, "/ja" => :ja, "/ch" => :"zh-CN", "/es" => :es }.each do |prefix, locale|
      get "#{prefix}/intro/service"
      assert_select ".service-lead", I18n.t("intro_page.service.lead", locale: locale)
      assert_select ".intro-points h3", 8
      assert_select ".service-list a[href=?]", "#{prefix}/orders?product_category=#{@category.id}"
      get "#{prefix}/intro"
      assert_select ".intro-section h2", 3
      get "#{prefix}/contacts"
      assert_select "h1", I18n.t("page_titles.contacts.index", locale: locale)
    end
  end

  test "내용이 없는 화면은 색인하지 않는다" do
    ["/reports", "/orders/new?product=#{@product.id}"].each do |path|
      get path
      assert_select "meta[name=robots][content*=noindex]", { count: 1 }, path
    end
  end

  test "언어별 주소는 앞에 언어가 붙고 서로를 hreflang 으로 가리킨다" do
    program = Program.create!(title: "테스트 프로그램", description: "설명")
    { "ko" => "", "en" => "/en", "ja" => "/ja", "zh-CN" => "/ch", "es" => "/es" }.each do |locale, prefix|
      ["/programs/#{program.id}", "/orders?product_category=#{@category.id}", "/manual/react"].each do |path|
        reset!
        get prefix + path
        assert_response :success, prefix + path
        assert_select "html[lang=?]", locale
        assert_select "link[rel=canonical][href=?]", "http://www.example.com#{prefix}#{path}"
        assert_select "link[rel=alternate][hreflang=en][href=?]", "http://www.example.com/en#{path}"
        assert_select "link[rel=alternate][hreflang=x-default][href=?]", "http://www.example.com#{path}"
        assert_select "header a[href=?]", "#{prefix}/programs"
        assert_select ".footer-lang-menu a[hreflang=ko][href=?]", path
        assert_select "#mobile_settings a[hreflang=ko][href=?]", path
        assert_select "#mobile_settings a.active[hreflang=?]", locale
        assert_select "#mobile_settings [data-theme-toggle]", 1
        assert_select "a[href*='locale=']", 0
      end
    end
  end

  test "예전 locale 주소는 새 주소로 한 번에 이동한다" do
    { "/programs?locale=en" => "/en/programs", "/?locale=en" => "/en", "/?locale=ko" => "/", "/ko" => "/", "/ko/faqs" => "/faqs",
      "/orders?locale=zh-CN&product_category=1" => "/ch/orders?product_category=1", "/faqs?locale=ko&page=1" => "/faqs",
      "/en/programs?locale=ja" => "/ja/programs", "/faqs?locale=xx" => "/faqs",
      "/en/products/3" => "/en/orders?product=3", "/product_categories/2" => "/orders?product_category=2" }.each do |from, to|
      get from
      assert_response :moved_permanently, from
      assert_redirected_to to
    end
  end

  test "주소에 언어가 없으면 직전에 본 언어와 상관없이 한국어" do
    get "/en/programs"
    get "/programs"
    assert_select "html[lang=ko]"
  end

  test "구글 태그는 GTAG_ID 가 있을 때만 나온다" do
    original = ENV["GTAG_ID"]
    ENV["GTAG_ID"] = "G-TEST123"
    get "/"
    assert_select "script[src=?]", "https://www.googletagmanager.com/gtag/js?id=G-TEST123", 1
    assert_includes response.body, "gtag('config', 'G-TEST123');"

    [nil, ""].each do |value|
      ENV["GTAG_ID"] = value
      get "/"
      assert_response :success
      assert_not_includes response.body, "googletagmanager"
      assert_not_includes response.body, "gtag("
    end
  ensure
    ENV["GTAG_ID"] = original
  end

  test "관리자 로그인 화면은 세션으로 언어를 바꾼다" do
    get "/admins/login?locale=en"
    assert_response :success
    assert_select "html[lang=en]"
    get "/admins/login"
    assert_select "html[lang=en]"
  end

  test "외국어 화면에서 문의와 주문을 하면 같은 언어로 돌아온다" do
    post "/en/contacts", params: { contact: { name: "John", email: "c@example.com", title: "Hi", contact_content_attributes: { content: "Hello" } } }
    assert_redirected_to "/en/contacts/#{Contact.last.id}"
    post "/ch/orders", params: { order: { name: "John", email: "d@example.com", product_ids: [@product.id], order_content_attributes: { content: "Hello" } } }
    assert_redirected_to "/ch/orders/#{Order.last.id}"
  end

  test "서비스 목록과 상세는 가격 없이 신청서로 이어지고 가격은 신청서에만 나온다" do
    get "/orders"
    assert_select ".service-card", 1
    assert_no_match(/1,000|"price"/, response.body)
    assert_select ".service-card a[href=?]", "/orders/new?product=#{@product.id}"
    get "/orders?product=#{@product.id}"
    assert_select "a.btn-order[href=?]", "/orders/new?product=#{@product.id}"
    assert_no_match(/1,000|"price"/, response.body)
    get "/orders/new?product=#{@product.id}"
    assert_select "details.order-price:not([open]) .order-summary-price", /\A\(대략\) 1,000원 ~\z/
    get "/orders?product_category=#{@category.id}"
    assert_select ".service-card", 1
    assert_no_match(/1,000|"price"/, response.body)
  end

  test "프로그램 상세에서 그 프로그램이 선택된 신청서로 간다" do
    @product.update!(use_program: true)
    program = Program.create!(title: "테스트 프로그램", description: "설명")
    get "/programs/#{program.id}"
    link = css_select(".program-order-link").first["href"]
    get link
    assert_select "#order_program_#{program.id}[checked]"
    get "/orders/new?product=#{@product.id}"
    assert_select "details#order_programs_box[open]", 1
    assert_select "details#order_content_box[open] .order-programs-optional", 1
    assert_select "#order_content_box textarea[name=?]", "order[order_content_attributes][content]"
  end

  test "자동 등록 방지 스크립트는 CSP nonce 를 가진다" do
    original = ApplicationHelper.instance_method(:turnstile_enabled?)
    ApplicationHelper.define_method(:turnstile_enabled?) { true }
    ["/contacts", "/orders/new?product=#{@product.id}"].each do |path|
      get path
      nonce = response.headers["Content-Security-Policy"][/'nonce-([^']+)'/, 1]
      assert nonce.present?
      assert_select "#submit-btn[disabled]", 1
      assert_select "#turnstile-container", 1
      css_select("script:not([src]):not([type='application/ld+json'])").each { |script| assert_equal nonce, script["nonce"], path }
    end
  ensure
    ApplicationHelper.define_method(:turnstile_enabled?, original)
  end

  test "신청 흐름 문구가 모든 언어에 있다" do
    I18n.available_locales.each do |locale|
      assert_equal I18n.t("order_flow", locale: :ko).keys, I18n.t("order_flow", locale: locale, fallback: false).keys, locale
    end
  end

  test "상품 설명 시드는 빈 설명과 예전 기본 문구만 채우고 직접 고친 설명은 둔다" do
    seed = -> { capture_io { load Rails.root.join("db/seeds/product_descriptions.rb") } }
    Product.delete_all
    products = (1..7).map { |id| Product.create!(id: id, product_category: @category, title: "상품 #{id}", price: 1000) }
    ProductContent.create!(product: products[2], content: "\n제대로웹의 프로그램이 운영될 서버 설정,설치 부터 시작하여\n설치 합니다.\n")
    products[3].update!(description: "관리자가 고친 설명")

    seed.call
    I18n.available_locales.each do |locale|
      I18n.with_locale(locale) do
        Product.order(:id).each do |product|
          assert product.translations.any? { |t| t.locale == locale && t.description.present? }, "#{locale} #{product.id}"
          assert product.product_content.translations.any? { |t| t.locale == locale && t.content.include?("· ") }, "#{locale} #{product.id}"
        end
      end
    end
    assert_match "원인을 찾아", Product.find(3).description
    assert_no_match "설치 부터", Product.find(3).product_content.content
    assert_equal "관리자가 고친 설명", Product.find(4).description
    assert_match "0개 반영", seed.call.first
    get "/orders?product=3"
    assert_select ".service-detail-body.order-card .service-detail-list li", 3
  ensure
    I18n.locale = I18n.default_locale
  end

  test "상품과 주문 화면이 열린다" do
    ["/orders?product=#{@product.id}", "/orders?product_category=#{@category.id}", "/orders/new?product=#{@product.id}"].each do |path|
      get path
      assert_response :success, path
    end
  end

  test "프로그램 목록 제목 옆에 분류 로고가 나온다" do
    language = ProgramLanguage.create!(title: "javascript")
    ["React", "로고 없는 분류"].each do |title|
      category = ProgramCategory.create!(title: title, program_language: language)
      program = Program.create!(title: "#{title} 프로그램", description: "설명")
      ProgramCategoriesProgram.create!(program_category: category, program: program)
    end

    get "/programs"
    assert_response :success
    assert_select "h2 .tech-icon", 1
    assert_select "h2 .tech-react[aria-label=?]", "React"
  end

  test "프로그램 목록을 분류로 거른다" do
    language = ProgramLanguage.create!(title: "javascript")
    react, rails, empty = ["React", "Ruby on Rails", "빈 분류"].map { |title| ProgramCategory.create!(title: title, program_language: language) }
    { react => "리액트 프로그램", rails => "레일즈 프로그램" }.each do |category, title|
      ProgramCategoriesProgram.create!(program_category: category, program: Program.create!(title: title, description: "설명"))
    end
    hidden = Program.create!(title: "숨긴 프로그램", description: "설명", enable: false)
    ProgramCategoriesProgram.create!(program_category: empty, program: hidden)

    get "/programs"
    assert_select ".program-item", 2
    assert_select ".program-filter option", 3
    assert_select ".program-count", "프로그램이 2개 있습니다."
    assert_select ".program-count strong", "2"
    assert_select ".program-filter option:first-child", "전체"
    assert_select ".program-filter option[selected]", 0

    get "/programs", params: { program_category: react.id }
    assert_select ".program-item", 1
    assert_select ".program-item h2 a", "리액트 프로그램"
    assert_select ".program-filter option[selected]", "React"
    assert_select ".program-count", "프로그램이 1개 있습니다."

    get "/programs", params: { program_category: empty.id }
    assert_response :success
    assert_select ".program-item", 2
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
    assert_select ".order-done h2", I18n.t("order_flow.contact_done_title")
  end

  test "비로그인 사용자가 주문한다" do
    assert_difference ["Order.count", "OrdersProduct.count"], 1 do
      post "/orders", params: { order: { name: "홍길동", email: "b@example.com", product_ids: [@product.id], order_content_attributes: { content: "내용" } } }
    end
    follow_redirect!
    assert_response :success
    assert_select ".order-done h2", 1
    assert_match "generate_lead", response.body
    get request.path
    assert_no_match "generate_lead", response.body
  end

  test "관리자가 아니면 관리자 화면은 404" do
    order = Order.create!(user: User.create!(name: "회원", email: "member@example.com", password: "password1"), title: "주문")
    check = lambda do
      ["/admin", "/admin/orders", "/admin/orders/#{order.id}", "/admin/orders.json"].each do |path|
        get path
        assert_response :not_found, path
      end
      delete "/admin/orders/#{order.id}"
      assert_response :not_found
      assert Order.exists?(order.id)
    end

    check.call
    sign_in order.user
    check.call
    get "/admins/login"
    assert_response :success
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
