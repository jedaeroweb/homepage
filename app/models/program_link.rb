class ProgramLink< ActiveRecord::Base
  translates :title
  # program_id 대신 program을 검사해야 프로그램과 함께 새로 만들 때(nested) 통과한다
  validates_presence_of :program, :program_link_category_id
  belongs_to :program_link_category
  belongs_to :program, inverse_of: :program_links

  def service?
    program_link_category_id == ProgramLinkCategory::SERVICE
  end

  # 체험 링크 중 데모인지 (별도 컬럼이 없어 한국어 제목 '체험(데모)'로 구분)
  def demo?
    service? && Globalize.with_locale(:ko) { title.to_s }.include?('데모')
  end

  # 화면 표시용 주소 (https://, 끝의 / 제거)
  def display_url
    link.to_s.strip.sub(%r{\Ahttps?://}i, '').chomp('/')
  end
end
