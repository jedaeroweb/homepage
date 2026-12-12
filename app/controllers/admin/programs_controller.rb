class Admin::ProgramsController < Admin::AdminController
  include AdminEnableToggle
  before_action :set_program, only: [:show, :edit, :update, :destroy, :toggle_enable]

  # GET /admin/programs
  def index
    params[:per_page] = 10 unless params[:per_page].present?

    @program_count = Program.count
    @programs = Program.includes(:program_pictures, :program_links).page(params[:page]).per(params[:per_page]).order('id desc')

    respond_to do |format|
      format.html
      format.json { render json: @programs }
    end
  end

  # GET /admin/programs/1
  def show
  end

  # GET /admin/programs/new
  def new
    @program = Program.new
    build_form_fields
  end

  # GET /admin/programs/1/edit
  def edit
    build_form_fields
  end

  # POST /admin/programs
  def create
    @program = Program.new(program_params)

    respond_to do |format|
      if @program.save
        format.html { redirect_to [:admin, @program], notice: t(:program, scope: [:activerecord, :models]) + t(:message_success_create) }
        format.json { render :show, status: :created, location: [:admin, @program] }
      else
        build_form_fields
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @program.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /admin/programs/1
  def update
    respond_to do |format|
      if @program.update(program_params)
        format.html { redirect_to [:admin, @program], notice: t(:program, scope: [:activerecord, :models]) + t(:message_success_update) }
        format.json { render :show, status: :ok, location: [:admin, @program] }
      else
        build_form_fields
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @program.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /admin/programs/1
  def destroy
    @program.destroy
    respond_to do |format|
      format.html { redirect_to admin_programs_url }
      format.json { head :no_content }
    end
  end

  private

  def set_program
    @program = Program.find(params[:id])
  end

  # 폼에 빈 입력칸(내용 1, 스크린샷 1, 링크 1)을 하나씩 붙인다
  def build_form_fields
    @program.build_program_content unless @program.program_content.present?
    @program.program_pictures.build
    @program.program_links.build
  end

  def program_params
    params.require(:program).permit(
      :title, :description, :enable,
      program_content_attributes: [:id, :content],
      program_pictures_attributes: [:id, :picture, :light_picture, :caption, :enable, :_destroy],
      program_links_attributes: [:id, :program_link_category_id, :title, :link, :enable, :_destroy]
    )
  end
end
