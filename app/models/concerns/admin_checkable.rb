# 관리자 확인 여부(checked_at). 관리자가 상세를 열면 확인 처리된다.
module AdminCheckable
  extend ActiveSupport::Concern

  included do
    scope :unchecked, -> { where(checked_at: nil) }
  end

  def checked?
    checked_at.present?
  end

  # updated_at과 검증을 건드리지 않고 확인 시각만 기록
  def mark_checked!
    update_column(:checked_at, Time.current) unless checked?
  end
end
