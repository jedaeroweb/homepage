class FaqsController < ApplicationController
  before_action :set_faq, only: [:show]

  # 제목은 언어 설정(set_locale) 이후에 정해야 하므로 initialize가 아닌 before_init에서 설정
  def before_init
    @controller_name = t(:menu_faq)
  end

  # GET /faqs
  # GET /faqs.json
  def index
    @categoryId=nil
    condition={enable: true}

    @faq_categories = FaqCategory.where(condition)

    if(params[:faq_category_id])
      @categoryId=params[:faq_category_id].to_i

      condition[:faq_category_id]=@categoryId
      @title = FaqCategory.find_by(id: @categoryId)&.title
    end

    @faq_count = Faq.where(condition).count
    @faqs = Faq.where(condition).order('id desc').page(params[:page]).per(10)

    respond_to do |format|
      format.html # _slide.html.erb
      format.json { render json: {:faqs=>@faqs} }
    end
  end

  # GET /faqs/1
  # GET /faqs/1.json
  def show
    @title = @faq.title
    @meta_description = @faq.localized_content.to_plain_text if @faq.localized_content.present?

    condition={enable: true}

    @faq_categories = FaqCategory.where(condition)

    @categoryId=@faq.faq_category_id
    condition[:faq_category_id]=@categoryId

    @faq_count = Faq.where(condition).count
    @faqs = Faq.where(:faq_category_id=>@categoryId).order('id desc').page(params[:page]).per(10)

    respond_to do |format|
      format.html # _slide.html.erb
      format.json { render json: @faq.faq_content}
    end
  end

  private
  # Use callbacks to share common setup or constraints between actions.
  def set_faq
    @faq = Faq.find(params[:id])
  end
end
