class HomeController < ApplicationController
  before_action :authenticate_user!, except: [ :index, :feed]

  def index
    @meta_url = request.base_url + HOME_LOCALE_PATHS.fetch(I18n.locale.to_s, "/")

    @slide_count = Program.where(enable: true).where.not(program_pictures_count: 0).count
    @programs = Program.where(:enable=>true).where.not(program_pictures_count: 0).order('id desc')
  end

  def feed
    @programs = Program.where(:enable=>true).order(id: :desc).limit(50)
    @products = Product.where(:enable=>true).order(id: :desc).limit(50)
    respond_to do |format|
      format.rss { render :layout => false }
    end
  end

  def no_auth

  end
end