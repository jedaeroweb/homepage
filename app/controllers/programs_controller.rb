class ProgramsController < ApplicationController
  before_action :set_program, only: [:show]
  def index
    @controller_name = t(:menu_program)

    @programs = Program.visible.includes(:program_links, :program_pictures, :program_categories)

    # 공개된 프로그램이 있는 분류만 선택 목록에 넣는다. 없는 분류를 요청하면 전체를 보여 준다
    visible_links = ProgramCategoriesProgram.where(program_id: Program.visible.select(:id))
    @program_categories = ProgramCategory.where(enable: true, id: visible_links.select(:program_category_id)).order(:id)
    @program_category = @program_categories.find_by(id: params[:program_category]) if params[:program_category].present?
    @programs = @programs.where(id: @program_category.program_categories_programs.select(:program_id)) if @program_category
  end

  def show
    @title = @program.title
    @meta_description = @program.description
    @meta_type = 'article'
    @meta_image = helpers.program_image_urls(@program).first

    # 이 프로그램을 골라 신청할 수 있는 서비스
    @program_services = Product.visible.where(use_program: true).includes(:translations).order(:id)

    # 목록과 같은 순서(id)로 이전/다음 프로그램
    programs = Program.visible
    @prev_program = programs.where('programs.id < ?', @program.id).order(id: :desc).first
    @next_program = programs.where('programs.id > ?', @program.id).order(id: :asc).first
  end

  private
  # Use callbacks to share common setup or constraints between actions.
  def set_program
    @program = Program.visible.find(params[:id])
  end
end