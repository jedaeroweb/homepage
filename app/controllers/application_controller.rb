class ApplicationController < ActionController::Base
  layout :layout

  before_action :set_locale
  before_action :normalize_seo_query_params
  before_action :before_init
  helper_method :default_meta_tags, :seo_noindex?, :hreflang_alternates, :localized_home_path

  def before_init
  end

  OG_LOCALES = { "ko" => "ko_KR", "en" => "en_US", "ja" => "ja_JP", "zh-CN" => "zh_CN", "es" => "es_ES" }.freeze

  def default_meta_tags
    # 제목: 직접 지정 > page_titles.<컨트롤러>.<액션> > 메뉴 이름 > 사이트 기본 제목
    page_title       = t("page_titles.#{controller_name}.#{action_name}", default: '')
    meta_title       = @title.presence || page_title.presence || @controller_name.presence || t(:default_title)
    # 페이지마다 다른 설명을 쓰도록: 직접 지정 > page_descriptions.<컨트롤러>.<액션> > 사이트 기본 설명
    page_description = t("page_descriptions.#{controller_name}.#{action_name}", default: '')
    meta_description = (@meta_description.presence || page_description.presence || t(:meta_description)).to_s.squish.truncate(160)
    meta_image       = @meta_image.presence || t(:meta_image)
    canonical        = @meta_url.presence || canonical_url_for_current_page
    og_title         = @og_title.presence || meta_title
    og_type          = @meta_type.presence || 'website'
    current_locale   = I18n.locale.to_s

    {
      site: t(:application_name),
      title: meta_title,
      description: meta_description,
      separator: t(:title_separator),
      reverse: true,
      canonical: canonical,
      noindex: seo_noindex?,
      follow: true,
      viewport: 'width=device-width, initial-scale=1',
      alternate: seo_noindex? ? {} : hreflang_alternates,
      og: {
        title: og_title,
        description: meta_description,
        url: canonical,
        image: meta_image,
        type: og_type,
        site_name: t(:application_name),
        locale: {
          _: OG_LOCALES.fetch(current_locale, current_locale),
          alternate: OG_LOCALES.except(current_locale).values
        }
      },
      twitter: {
        card: 'summary_large_image',
        title: og_title,
        description: meta_description,
        image: meta_image
      }
    }
  end

  # 내부 링크에 locale 유지
  # 단, 기본 언어는 URL에 붙이지 않음
  def default_url_options(options = {})
    opts = options ? options.dup : {}

    locale = I18n.locale.to_s
    if locale != I18n.default_locale.to_s
      opts[:locale] ||= locale
    end

    opts
  end

  def layout
    if params[:no_layout]
      false
    else
      'application'
    end
  end

  def set_locale
    locale = params[:locale].presence || session[:locale].presence || I18n.default_locale
    locale = locale.to_s

    allowed = I18n.available_locales.map(&:to_s)
    locale = I18n.default_locale.to_s unless allowed.include?(locale)

    I18n.locale = locale
    session[:locale] = locale
  end

  private

  # 기본 locale 제거 + page=1 제거
  # 예:
  # /products?locale=ko&page=2 -> /products?page=2
  # /products?page=1&locale=en -> /products?locale=en
  def normalize_seo_query_params
    clean = request.query_parameters.deep_dup
    changed = false

    # 기본 locale 제거
    if clean["locale"].to_s == I18n.default_locale.to_s
      clean.delete("locale")
      changed = true
    end

    # page=1 제거
    if clean["page"].to_s == "1"
      clean.delete("page")
      changed = true
    end

    return unless changed

    uri = URI.parse(request.path)
    uri.query = clean.to_query.presence

    redirect_to uri.to_s, status: :moved_permanently
  end

  # 공통 noindex 규칙
  # 필요하면 각 컨트롤러에서 override 가능
  def seo_noindex?
    return true if params[:no_layout].present?
    return true if params[:sort].present?
    return true if params[:q].present?

    return true if controller_name == "tags"
    # 신청·문의 작성/완료 화면은 검색 결과에 나올 내용이 없다
    return true if %w[orders contacts].include?(controller_name) && action_name != "index"

    filter_keys = %w[list_type faq_category_id program_category product tag tags search keyword order direction per view tab commit utf8]

    (params.keys.map(&:to_s) & filter_keys).any?
  end

  # canonical에는 locale(비기본 언어만) + page(2 이상만)만 허용
  # 나머지 sort/filter/q 등은 제거
  def canonical_url_for_current_page
    allowed = {}

    page = params[:page].to_i
    allowed[:page] = page if page > 1

    locale = params[:locale].presence&.to_s
    if locale.present? && locale != I18n.default_locale.to_s
      allowed[:locale] = locale
    end

    uri = URI.parse(request.base_url + request.path)
    uri.query = allowed.to_query.presence
    uri.to_s
  end

  # 언어별 대체 URL (hreflang)
  # 기본 언어는 locale 파라미터 없이, 나머지는 ?locale=xx 로 노출
  HOME_LOCALE_PATHS = { "ko" => "/", "en" => "/en", "ja" => "/ja", "zh-CN" => "/ch", "es" => "/es" }.freeze

  # 언어별 홈 주소 (/, /en, /ja, /ch, /es)
  def localized_home_path(locale = I18n.locale)
    HOME_LOCALE_PATHS.fetch(locale.to_s, root_path)
  end

  # hreflang에서도 유지해야 하는 쿼리 파라미터 (색인되는 다른 페이지를 가리키는 값)
  # 예: /orders?product_category=4 의 영어판은 /orders?locale=en&product_category=4
  HREFLANG_KEEP_PARAMS = %w[product_category].freeze

  def hreflang_alternates
    if controller_name == "home" && action_name == "index"
      alternates = HOME_LOCALE_PATHS.transform_values { |path| request.base_url + path }
      alternates["x-default"] = alternates[I18n.default_locale.to_s]
      return alternates
    end

    base = request.base_url + request.path
    page = params[:page].to_i
    kept = request.query_parameters.slice(*HREFLANG_KEEP_PARAMS).compact_blank

    alternates = I18n.available_locales.map(&:to_s).each_with_object({}) do |loc, h|
      q = kept.dup
      q[:page] = page if page > 1
      q[:locale] = loc unless loc == I18n.default_locale.to_s
      h[loc] = [base, q.to_query.presence].compact.join("?")
    end
    alternates["x-default"] = alternates[I18n.default_locale.to_s]
    alternates
  end

  protected

  def verify_turnstile
    token = params["cf-turnstile-response"]
    return false if token.blank?

    uri = URI("https://challenges.cloudflare.com/turnstile/v0/siteverify")
    response = Net::HTTP.post_form(uri, {
      "secret" => ENV["TURNSTILE_SECRET_KEY"],
      "response" => token,
      "remoteip" => request.remote_ip
    })

    json = JSON.parse(response.body)
    json["success"] == true
  end
end