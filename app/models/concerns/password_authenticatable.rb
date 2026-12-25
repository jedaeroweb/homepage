# 비밀번호 로그인(has_secure_password)과 로그인 세션
module PasswordAuthenticatable
  extend ActiveSupport::Concern

  # 예전 Devise 해시는 비밀번호 뒤에 이 값을 붙여 만들었다. 기존 계정이 한 번씩 로그인해 새 해시로 바뀌면
  # 이 상수와 authenticate_password 재정의를 지워도 된다.
  LEGACY_PEPPER = "6d138eac1aebdfca0b9c931a59f79ceec581e5d8ec39c9889c2e6140c78c3b7f7ebe0d40232374ea777453c321f0bc7b6130a9eb0e4c5c3900e3bb3992bdebb8".freeze

  included do
    has_secure_password
    has_many :sessions, as: :authenticatable, dependent: :delete_all

    normalizes :email, with: ->(email) { email.strip.downcase }
    validates :password, length: { minimum: 6 }, allow_blank: true

    # 비밀번호가 바뀌면 다른 기기의 로그인도 모두 끊는다
    after_update { sessions.delete_all if saved_change_to_password_digest? }

    # has_secure_password 가 만든 메서드보다 먼저 불리도록 클래스에 직접 정의한다
    def authenticate_password(password)
      super || authenticate_legacy_password(password)
    end
    alias_method :authenticate, :authenticate_password
  end

  private

  # 예전 해시와 맞으면 새 해시로 바꿔 저장한다
  def authenticate_legacy_password(password)
    return false if password.blank? || password_digest.blank?
    return false unless BCrypt::Password.new(password_digest).is_password?("#{password}#{LEGACY_PEPPER}")

    update_columns(password_digest: BCrypt::Password.create(password, cost: BCrypt::Engine.cost))
    self
  end
end
