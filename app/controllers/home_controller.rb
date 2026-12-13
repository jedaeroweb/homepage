class HomeController < ApplicationController
  before_action :authenticate_user!, except: [ :index, :feed]

  def index
    @meta_url = request.base_url + HOME_LOCALE_PATHS.fetch(I18n.locale.to_s, "/")

    # 스크린샷이 있는 최신 프로그램 6개를 카드로 보여준다
    @programs = Program.visible.where.not(program_pictures_count: 0)
                       .includes(:program_pictures, :program_links).order(id: :desc).limit(6)
  end

  def feed
    @programs = Program.where(:enable=>true).order(id: :desc).limit(50)
    @products = Product.visible.order(id: :desc).limit(50)
    respond_to do |format|
      format.rss { render :layout => false }
    end
  end

  def no_auth

  end
end