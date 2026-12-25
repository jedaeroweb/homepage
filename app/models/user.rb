class User < ActiveRecord::Base
  include PasswordAuthenticatable

  validates_presence_of :name, :email, :on => :create
  validates_length_of :email, :within => 4..255
  validates :email, format: { with: URI::MailTo::EMAIL_REGEXP }
  validates_uniqueness_of :email, allow_blank: true, if: :will_save_change_to_email?
  has_many :user_authorizations
end
