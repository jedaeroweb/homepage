class SitemapController < ApplicationController
  def index
    @controller_name = t(:sitemap)
    @title = t(:sitemap)

    # 공개 화면과 같은 기준(보임 상태)으로만 보여준다
    @programs = Program.visible.order(:id)
    @faq_categories = FaqCategory.order(:id)
    @product_categories = ProductCategory.visible.order(:id)
                                         .includes(:products)
  end
end
