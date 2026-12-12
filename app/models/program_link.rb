class ProgramLink< ActiveRecord::Base
  translates :title
  # program_id 대신 program을 검사해야 프로그램과 함께 새로 만들 때(nested) 통과한다
  validates_presence_of :program, :program_link_category_id
  belongs_to :program_link_category
  belongs_to :program, inverse_of: :program_links
end
