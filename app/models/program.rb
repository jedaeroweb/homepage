class Program < ActiveRecord::Base
  translates :title, :description
  validates_presence_of :title
  scope :visible, -> { where(enable: true) }
  validates_length_of :title, :minimum => 3, :maximum => 60, :allow_blank => true
  has_many :program_categories_programs, dependent: :destroy
  has_many :program_categories, :through => :program_categories_programs
  has_many :program_links, dependent: :destroy
  has_many :program_pictures, -> { order(:id) }, dependent: :destroy
  has_many :orders_programs, dependent: :destroy
  has_many :orders, through: :orders_programs
  has_one :program_content, :foreign_key => :id, :dependent => :destroy
  # 관리자 폼: 새 항목은 필수값이 비어 있으면 무시한다
  accepts_nested_attributes_for :program_content, :allow_destroy => true,
                                :reject_if => ->(a) { a['id'].blank? && a['content'].blank? }
  accepts_nested_attributes_for :program_pictures, :allow_destroy => true,
                                :reject_if => ->(a) { a['id'].blank? && a['picture'].blank? }
  accepts_nested_attributes_for :program_links, :allow_destroy => true,
                                :reject_if => ->(a) { a['id'].blank? && a['link'].blank? }
end
