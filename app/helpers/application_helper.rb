module ApplicationHelper

  # 푸터 언어 선택기: 언어 이름은 각 언어 자체 표기로 보여준다 (번역하지 않음)
  SITE_LANGUAGES = [
    { code: 'ko',    label: '한국어' },
    { code: 'en',    label: 'English' },
    { code: 'ja',    label: '日本語' },
    { code: 'zh-CN', label: '简体中文' },
    { code: 'es',    label: 'Español' }
  ].freeze

  def site_languages
    SITE_LANGUAGES
  end

  def current_site_language
    SITE_LANGUAGES.find { |l| l[:code] == I18n.locale.to_s } || SITE_LANGUAGES.first
  end

  # 현재 페이지를 유지한 채 언어만 바꾸는 URL
  def switch_locale_url(code)
    # 홈은 언어별 전용 주소(/en, /ja, /ch, /es)가 canonical.
    # 기본 언어(ko)는 /?locale=ko 로 보내야 세션 언어가 바뀐 뒤 / 로 301 이동한다.
    if controller_path == 'home' && action_name == 'index' && code != I18n.default_locale.to_s
      return localized_home_path(code)
    end

    url_for(request.query_parameters.symbolize_keys.except(:locale).merge(locale: code, only_path: true))
  end

  # 관리자 메뉴 배지: 아직 확인 안 한 주문/상담 수 (상담은 관리자 목록에 나오는 것만)
  def admin_unchecked_counts
    @admin_unchecked_counts ||= begin
      orders = Order.unchecked.count
      contacts = Contact.where(enable: true).unchecked.count
      { orders: orders, contacts: contacts, total: orders + contacts }
    end
  end

  # 원화 금액: 한국어는 "12,000원", 다른 언어는 "₩12,000"
  def won(amount)
    number = number_with_delimiter(amount.to_i)
    I18n.locale.to_s == 'ko' ? "#{number}원" : "₩#{number}"
  end

  def admin_count_badge(count, **options)
    return if count.to_i.zero?
    tag.span(count > 99 ? '99+' : count, class: "badge rounded-pill text-bg-danger #{options[:class]}".strip,
             title: options[:title])
  end

  def flag_icon(lang)
    tag.span(class: "flag-icon flag-#{lang[:code]}", 'aria-hidden': true)
  end

  # Lucide 아이콘 (MIT). 필요한 것만 인라인 SVG로 둔다.
  LUCIDE_ICONS = {
    sun: '<circle cx="12" cy="12" r="4"/><path d="M12 2v2"/><path d="M12 20v2"/><path d="m4.93 4.93 1.41 1.41"/><path d="m17.66 17.66 1.41 1.41"/><path d="M2 12h2"/><path d="M20 12h2"/><path d="m6.34 17.66-1.41 1.41"/><path d="m19.07 4.93-1.41 1.41"/>',
    moon: '<path d="M12 3a6 6 0 0 0 9 9 9 9 0 1 1-9-9Z"/>',
    languages: '<path d="m5 8 6 6"/><path d="m4 14 6-6 2-3"/><path d="M2 5h12"/><path d="M7 2h1"/><path d="m22 22-5-10-5 10"/><path d="M14 18h6"/>',
    check: '<path d="M20 6 9 17l-5-5"/>',
    chevron_up: '<path d="m18 15-6-6-6 6"/>',
    log_in: '<path d="m10 17 5-5-5-5"/><path d="M15 12H3"/><path d="M15 3h4a2 2 0 0 1 2 2v14a2 2 0 0 1-2 2h-4"/>',
    log_out: '<path d="m16 17 5-5-5-5"/><path d="M21 12H9"/><path d="M9 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h4"/>',
    # 관리자 사이드바
    layout_dashboard: '<rect width="7" height="9" x="3" y="3" rx="1"/><rect width="7" height="5" x="14" y="3" rx="1"/><rect width="7" height="9" x="14" y="12" rx="1"/><rect width="7" height="5" x="3" y="16" rx="1"/>',
    package: '<path d="M11 21.73a2 2 0 0 0 2 0l7-4A2 2 0 0 0 21 16V8a2 2 0 0 0-1-1.73l-7-4a2 2 0 0 0-2 0l-7 4A2 2 0 0 0 3 8v8a2 2 0 0 0 1 1.73z"/><path d="M12 22V12"/><path d="m3.3 7 7.703 4.734a2 2 0 0 0 1.994 0L20.7 7"/><path d="m7.5 4.27 9 5.15"/>',
    app_window: '<rect x="2" y="4" width="20" height="16" rx="2"/><path d="M10 4v4"/><path d="M2 8h20"/><path d="M6 4v4"/>',
    receipt: '<path d="M4 2v20l2-1 2 1 2-1 2 1 2-1 2 1 2-1 2 1V2l-2 1-2-1-2 1-2-1-2 1-2-1-2 1Z"/><path d="M16 8h-6a2 2 0 1 0 0 4h4a2 2 0 1 1 0 4H8"/><path d="M12 17.5v-11"/>',
    users: '<path d="M16 21v-2a4 4 0 0 0-4-4H6a4 4 0 0 0-4 4v2"/><circle cx="9" cy="7" r="4"/><path d="M22 21v-2a4 4 0 0 0-3-3.87"/><path d="M16 3.13a4 4 0 0 1 0 7.75"/>',
    messages_square: '<path d="M14 9a2 2 0 0 1-2 2H6l-4 4V4a2 2 0 0 1 2-2h8a2 2 0 0 1 2 2z"/><path d="M18 9h2a2 2 0 0 1 2 2v11l-4-4h-6a2 2 0 0 1-2-2v-1"/>',
    external_link: '<path d="M15 3h6v6"/><path d="M10 14 21 3"/><path d="M18 13v6a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2V8a2 2 0 0 1 2-2h6"/>',
    house: '<path d="M15 21v-8a1 1 0 0 0-1-1h-4a1 1 0 0 0-1 1v8"/><path d="M3 10a2 2 0 0 1 .709-1.528l7-5.999a2 2 0 0 1 2.582 0l7 5.999A2 2 0 0 1 21 10v9a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2z"/>',
    info: '<circle cx="12" cy="12" r="10"/><path d="M12 16v-4"/><path d="M12 8h.01"/>',
    life_buoy: '<circle cx="12" cy="12" r="10"/><path d="m4.93 4.93 4.24 4.24"/><path d="m14.83 9.17 4.24-4.24"/><path d="m14.83 14.83 4.24 4.24"/><path d="m9.17 14.83-4.24 4.24"/><circle cx="12" cy="12" r="4"/>',
    github: '<path d="M15 22v-4a4.8 4.8 0 0 0-1-3.5c3 0 6-2 6-5.5.08-1.25-.27-2.48-1-3.5.28-1.15.28-2.35 0-3.5 0 0-1 0-3 1.5-2.64-.5-5.36-.5-8 0C6 2 5 2 5 2c-.3 1.15-.3 2.35 0 3.5A5.403 5.403 0 0 0 4 9c0 3.5 3 5.5 6 5.5-.39.49-.68 1.05-.85 1.65-.17.6-.22 1.23-.15 1.85v4"/><path d="M9 18c-4.51 2-5-2-7-2"/>',
    download: '<path d="M21 15v4a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2v-4"/><path d="m7 10 5 5 5-5"/><path d="M12 15V3"/>',
    link: '<path d="M10 13a5 5 0 0 0 7.54.54l3-3a5 5 0 0 0-7.07-7.07l-1.72 1.71"/><path d="M14 11a5 5 0 0 0-7.54-.54l-3 3a5 5 0 0 0 7.07 7.07l1.71-1.71"/>',
    # 메인 페이지
    gift: '<rect x="3" y="8" width="18" height="4" rx="1"/><path d="M12 8v13"/><path d="M19 12v7a2 2 0 0 1-2 2H7a2 2 0 0 1-2-2v-7"/><path d="M7.5 8a2.5 2.5 0 0 1 0-5A4.8 8 0 0 1 12 8a4.8 8 0 0 1 4.5-5 2.5 2.5 0 0 1 0 5"/>',
    code_xml: '<path d="m18 16 4-4-4-4"/><path d="m6 8-4 4 4 4"/><path d="m14.5 4-5 16"/>',
    wrench: '<path d="M14.7 6.3a1 1 0 0 0 0 1.4l1.6 1.6a1 1 0 0 0 1.4 0l3.77-3.77a6 6 0 0 1-7.94 7.94l-6.91 6.91a2.12 2.12 0 0 1-3-3l6.91-6.91a6 6 0 0 1 7.94-7.94l-3.76 3.76z"/>',
    arrow_right: '<path d="M5 12h14"/><path d="m12 5 7 7-7 7"/>'
  }.freeze

  def lucide_icon(name, size: 18, css: nil)
    tag.svg(LUCIDE_ICONS.fetch(name).html_safe,
            xmlns: 'http://www.w3.org/2000/svg', width: size, height: size, viewBox: '0 0 24 24',
            fill: 'none', stroke: 'currentColor', 'stroke-width': 2, 'stroke-linecap': 'round',
            'stroke-linejoin': 'round', class: ['lucide-icon', css].compact.join(' '), 'aria-hidden': true)
  end

  def format_number(num)
    sprintf('%0.0f', num / 10000)+'만'
  end
  def list_param(lparam)
    lparam[:controller] = nil
    lparam[:action] = nil
    lparam[:id] = nil

    return lparam
  end

  def show_param(lparam)
    return lparam
  end

  def link_to_home
    link_to('홈', root_path, :title => '홈으로')
  end

  def actionNameChange(action_name)
    case action_name
    when 'index'
      return t(:action_index)
    when 'complete'
      return t(:action_new)
    when 'edit'
      return t(:action_edit)
    when 'show'
      return t(:action_show)
    else
    end
  end

  def current_controller(aa)
    if aa.include?(params[:controller])
      return 'class="current"'
    end
  end

  def display_use_trans(use)
    if use
      return t(:use)
    else
      return t(:not_use)
    end
  end

  def display_payment_method(accounts)
    payment_method = []

    accounts.each do |account|
      unless account.cash.zero?
        payment_method.push(t(:cash));
      end

      unless account.credit.zero?
        payment_method.push(t(:credit));
      end

      unless account.point.zero?
        payment_method.push(t(:point));
      end
    end

    return payment_method.uniq.join(',')
  end

  def get_dt_format(date)
    return I18n.l date.to_date
  end

  def user_search_type_check(type, default = false)
    if default
      match = true
    else
      match = false
    end

    if params[:search_field].present?
      if params[:search_field] == type
        match = true
      else
        match = false
      end
    end

    if match
      return 'checked="checked"'
    else
      return ''
    end
  end

  def display_user_photo(current_user)
    if current_user.user_picture.present?
      return image_tag(current_user.user_picture.picture.tiny_thumb.url, { height: 30,width: 30,class: 'rounded-circle d-none d-lg-inline-block'})
    else
      return raw('<i class="material-icons">person</i>');
    end
  end

  def display_company_photo(current_company)
    if current_company.company_pictures.present?
      return image_tag(current_company.company_pictures[0].picture.tiny_thumb.url, { height: 30,width: 30,class: 'rounded-circle d-none d-lg-inline-block'})
    else
      return raw('');
    end
  end


  def display_company_title(title,company_id)
    if session[:company_id].present?
      if company_id==session[:company_id]
        return title
      end
    end

    if user_signed_in?
      unless AcceptedBidding.includes(:ad).where('ad.user_id': current_user.id, company_id: company_id).where('biddings.updated_at>?',Time.now-3.days).count.zero?
        return title
      end
    end

    if title.length > 5
      return '**'+title[2..3]+'**';
    else
      return title[0..0]+'**';
    end
  end


end
