class ProgramLinkCategory < ActiveRecord::Base
  SERVICE = 1 # 체험/데모 (db/seeds.rb)

  validates_length_of :title, :maximum => 60
  has_many :program_links
end
