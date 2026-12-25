class ApplicationController < ActionController::Base
  include Authentication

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

  # 내부 링크에 언어 유지: /en/programs 처럼 주소 앞에 붙는다.
  # 기본 언어는 nil 을 명시해야 현재 주소의 언어가 따라붙지 않고, program_path(program) 의 인자 순서도 맞는다
  def default_url_options
    { locale: LocalePaths.segment(I18n.locale) }
  end

  def layout
    if params[:no_layout]
      false
    else
      'application'
    end
  end

  # 주소에 언어가 들어가는 공개 화면. 나머지(관리자, 로그인)는 ?locale= 과 세션으로 언어를 정한다
  LOCALIZED_CONTROLLERS = %w[home faqs manuals contacts intro programs orders reports notices sitemap].freeze

  def set_locale
    requested = LocalePaths.locale_for(params[:locale])
    requested ||= LocalePaths.locale_for(session[:locale]) unless localized_page?
    locale = requested || I18n.default_locale.to_s

    I18n.locale = locale
    session[:locale] = locale
  end

  private

  def localized_page?
    LOCALIZED_CONTROLLERS.include?(controller_path)
  end

  # 예전 ?locale= 주소와 page=1 을 대표 주소로 한 번에 301 이동
  # 예:
  # /programs/1?locale=en -> /en/programs/1
  # /orders?locale=zh-CN&product_category=1 -> /ch/orders?product_category=1
  # /faqs?page=1 -> /faqs
  def normalize_seo_query_params
    return unless request.get? || request.head?

    clean = request.query_parameters.deep_dup
    path = request.path.sub(%r{\A/+}, '/')
    changed = false

    if clean.key?("locale") && (localized_page? || clean["locale"].to_s == I18n.default_locale.to_s)
      locale = LocalePaths.locale_for(clean.delete("locale"))
      path = LocalePaths.localize(path, locale) if localized_page? && locale
      changed = true
    end

    if clean["page"].to_s == "1"
      clean.delete("page")
      changed = true
    end

    return unless changed

    redirect_to [path, clean.to_query.presence].compact.join("?"), status: :moved_permanently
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

  # canonical에는 page(2 이상만)만 허용. 언어는 주소 경로에 들어 있다
  # 나머지 sort/filter/q 등은 제거
  def canonical_url_for_current_page
    page = params[:page].to_i
    query = { page: page }.to_query if page > 1
    [request.base_url + request.path, query].compact.join("?")
  end

  # 언어별 홈 주소 (/, /en, /ja, /ch, /es)
  def localized_home_path(locale = I18n.locale)
    LocalePaths.localize("/", locale)
  end

  # hreflang에서도 유지해야 하는 쿼리 파라미터 (색인되는 다른 페이지를 가리키는 값)
  # 예: /orders?product_category=4 의 영어판은 /en/orders?product_category=4
  HREFLANG_KEEP_PARAMS = %w[product_category].freeze

  # 언어별 대체 URL (hreflang)
  def hreflang_alternates
    return {} unless localized_page?

    page = params[:page].to_i
    query = request.query_parameters.slice(*HREFLANG_KEEP_PARAMS).compact_blank
    query[:page] = page if page > 1

    alternates = I18n.available_locales.map(&:to_s).index_with do |locale|
      [request.base_url + LocalePaths.localize(request.path, locale), query.to_query.presence].compact.join("?")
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