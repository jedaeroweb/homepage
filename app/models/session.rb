# 로그인 하나. 브라우저는 서명된 쿠키로 id 만 가지고 있다
class Session < ApplicationRecord
  IDLE_TIMEOUT = 1.day
  REMEMBER_FOR = 2.weeks

  belongs_to :authenticatable, polymorphic: true

  scope :active, -> {
    where(remember: false, updated_at: IDLE_TIMEOUT.ago..).or(where(remember: true, created_at: REMEMBER_FOR.ago..))
  }

  # 요청마다 쓰지 않도록 5분에 한 번만 마지막 사용 시각을 남긴다
  def keep_alive
    touch if updated_at < 5.minutes.ago
  end
end
