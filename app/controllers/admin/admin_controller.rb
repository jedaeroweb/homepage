class Admin::AdminController < ApplicationController
  #load_and_authorize_resource except: [:create]
  load_and_authorize_resource

  def current_ability
    @current_ability ||= AdminAbility.new(current_admin)
  end

  def resource_name
    :admin
  end

  def resource
    @resource ||= Admin.new
  end

  def devise_mapping
    @devise_mapping ||= Devise.mappings[:admin]
  end

  rescue_from CanCan::AccessDenied do |_exception|
    # 관리자가 아니면 관리자 화면이 있다는 것도 알리지 않는다. 로그인은 /admins/login 으로 직접 들어간다
    render file: Rails.public_path.join("404.html"), status: :not_found, layout: false, content_type: "text/html"
  end

  def layout
    if params[:no_layout]
      false
    else
      if params[:popup]
        'admin/popup'
      else
        'admin/application'
      end
    end
  end
end
