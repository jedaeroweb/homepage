class Program < ActiveRecord::Base
  is_impressionable
  translates :title, :description
  validates_presence_of :title
  validates_length_of :title, :minimum => 3, :maximum => 60, :allow_blank => true
  has_many :program_categories_programs
  has_many :program_categories, :through => :program_categories_programs
  has_many :program_links
  has_many :program_pictures, dependent: :destroy
  has_one :program_content, :foreign_key => :id, :dependent => :destroy
  accepts_nested_attributes_for :program_content, :allow_destroy => true
  accepts_nested_attributes_for :program_pictures, :allow_destroy => true
end
