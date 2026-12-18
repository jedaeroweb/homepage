# Set the host name for URL creation
SitemapGenerator::Sitemap.default_host = "https://www.jedaeroweb.co.kr"

SitemapGenerator::Sitemap.create(include_root: false) do
  # 언어별 URL을 각각 <url>로 등록하고, 각 항목에 모든 언어의 hreflang 대체 주소를 함께 넣는다.
  # (구글 권장: 한 페이지의 모든 언어판이 서로를 가리켜야 함)
  # 기본 언어(ko)는 locale 파라미터 없이, 나머지는 ?locale=xx (페이지의 hreflang/canonical과 같은 규칙)
  host = SitemapGenerator::Sitemap.default_host
  default_locale = I18n.default_locale.to_s
  locales = I18n.available_locales.map(&:to_s)

  url_for_locale = lambda do |path, params, locale|
    query = locale == default_locale ? params : params.merge(locale: locale)
    query.empty? ? path : "#{path}?#{query.to_query}"
  end

  # 언어판 묶음 하나를 등록한다. paths: { "ko" => "/x", "en" => "/x?locale=en", ... }
  # lastmod 를 주지 않으면 gem 이 매번 현재 시각을 넣어 검색엔진이 수정일을 믿지 않게 된다. 모르는 값은 비운다.
  add_group = lambda do |paths, **opts|
    opts = { lastmod: nil }.merge(opts)
    alternates = paths.map { |locale, path| { href: "#{host}#{path}", lang: locale } }
    alternates << { href: "#{host}#{paths[default_locale]}", lang: "x-default" }
    paths.each_value { |path| add path, **opts, alternates: alternates }
  end

  add_localized = lambda do |path, params = {}, **opts|
    paths = locales.index_with { |locale| url_for_locale.call(path, params, locale) }
    add_group.call(paths, **opts)
  end

  # 언어별 홈: / , /en , /ja , /ch , /es
  add_group.call(ApplicationController::HOME_LOCALE_PATHS.slice(*locales), priority: 1.0, changefreq: 'weekly')

  add_localized.call intro_path, {}, priority: 0.8, changefreq: 'monthly'
  add_localized.call intro_service_path, {}, priority: 0.8, changefreq: 'monthly'

  add_localized.call programs_path, {}, priority: 0.9, changefreq: 'monthly'
  Program.where(enable: true).find_each do |program|
    add_localized.call program_path(program), {}, lastmod: program.updated_at
  end

  add_localized.call orders_path, {}, priority: 0.9, changefreq: 'weekly'
  ProductCategory.where(enable: true).find_each do |category|
    add_localized.call orders_path, { product_category: category.id },
                       priority: 0.8, changefreq: 'weekly', lastmod: category.updated_at
  end

  add_localized.call faqs_path, {}, priority: 0.9, changefreq: 'monthly'
  Faq.where(enable: true).find_each do |faq|
    add_localized.call faq_path(faq), {}, lastmod: faq.updated_at
  end

  add_localized.call manual_path, {}, priority: 0.8, changefreq: 'monthly'
  add_localized.call react_manual_path, {}, priority: 0.8, changefreq: 'monthly'

  add_localized.call contacts_path, {}, priority: 0.5, changefreq: 'yearly'
end
