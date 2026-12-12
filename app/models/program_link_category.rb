class ProgramLinkCategory < ActiveRecord::Base
  SERVICE = 1    # 체험/데모 (db/seeds.rb)
  REPOSITORY = 2 # GitHub 저장소
  DOWNLOAD = 3   # 소스 zip 다운로드

  validates_length_of :title, :maximum => 60
  has_many :program_links
end
