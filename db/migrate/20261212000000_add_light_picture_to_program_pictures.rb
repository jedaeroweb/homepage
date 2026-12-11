class AddLightPictureToProgramPictures < ActiveRecord::Migration[7.1]
  def change
    # picture: 다크 테마용(기본), light_picture: 라이트 테마용(없으면 picture를 공용으로 사용)
    add_column :program_pictures, :light_picture, :string
  end
end
