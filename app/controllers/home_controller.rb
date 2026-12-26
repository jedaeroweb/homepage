class HomeController < ApplicationController
  def index
    @meta_url = request.base_url + localized_home_path

    # 스크린샷이 있는 공개 프로그램 전부를 등록순(제대로웹 홈페이지가 처음)으로 보여준다
    @programs = Program.visible.where.not(program_pictures_count: 0)
                       .includes(:program_pictures, :program_links).order(:id)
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