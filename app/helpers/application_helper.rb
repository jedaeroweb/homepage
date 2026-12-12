module ApplicationHelper

  # 푸터 언어 선택기: 언어 이름은 각 언어 자체 표기로 보여준다 (번역하지 않음)
  SITE_LANGUAGES = [
    { code: 'ko',    label: '한국어' },
    { code: 'en',    label: 'English' },
    { code: 'ja',    label: '日本語' },
    { code: 'zh-CN', label: '简体中文' }
  ].freeze

  def site_languages
    SITE_LANGUAGES
  end

  def current_site_language
    SITE_LANGUAGES.find { |l| l[:code] == I18n.locale.to_s } || SITE_LANGUAGES.first
  end

  # 현재 페이지를 유지한 채 언어만 바꾸는 URL
  def switch_locale_url(code)
    # 홈은 언어별 전용 주소(/en, /ja, /ch)가 canonical.
    # 기본 언어(ko)는 /?locale=ko 로 보내야 세션 언어가 바뀐 뒤 / 로 301 이동한다.
    if controller_name == 'home' && action_name == 'index' && code != I18n.default_locale.to_s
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
    chevron_up: '<path d="m18 15-6-6-6 6"/>'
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

  def manage_width(model)
    if can?(:delete, model) and can?(:update, model)
      return ' style=width:170px;'
    else
      return ' style=width:90px'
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
