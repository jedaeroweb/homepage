class ProgramsController < ApplicationController
  before_action :set_program, only: [:show]
  def index
    @controller_name = t(:menu_program)

    @programs = Program.visible.includes(:program_links, :program_pictures)
  end

  def show
    @title = @program.title
    @meta_description = @program.description
    @meta_type = 'article'
  end

  private
  # Use callbacks to share common setup or constraints between actions.
  def set_program
    @program = Program.visible.find(params[:id])
  end
end