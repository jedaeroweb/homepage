class ProgramPicture < ApplicationRecord
  belongs_to :program, autosave: true, counter_cache: true
  # picture: 다크 테마용(기본), light_picture: 라이트 테마용(선택)
  mount_uploader :picture, ProgramPictureUploader
  mount_uploader :light_picture, ProgramPictureUploader
end
