# 프로그램 추가 스크린샷 (public/images). 첫 번째 대표 화면은 db/seeds.rb 에서 넣는다.
#
# - db:seed 마지막에 함께 실행된다.
# - 이미 데이터가 있는 운영 서버에서는 이 파일만 따로 실행한다:
#     bin/rails db:seed:screenshots
#   같은 이름의 스크린샷이 이미 있으면 건너뛰므로 여러 번 실행해도 된다.
#
# 파일은 다크 테마용 이름.jpg 와 라이트 테마용 이름_light.jpg 한 쌍이다.

screenshots = {
  1 => %w[company4 company5 company6],
  2 => %w[community4 community5 community6],
  3 => %w[interior3 interior4],
  4 => %w[pamphlet3 pamphlet4 pamphlet5],
  5 => %w[signature_movement3 signature_movement4],
  6 => %w[cafe5 cafe6 cafe7],
  7 => %w[shopping2 shopping3],
  8 => %w[survey2 survey3],
  9 => %w[reward2 reward3], # ad_manage. 광고 차단기에 걸리지 않게 파일 이름에 ad 를 쓰지 않는다
  10 => %w[fitness2 fitness3],
  11 => %w[numerical_analysis2 numerical_analysis3],
  12 => %w[parcel_sorter2 parcel_sorter3]
}

added = 0
screenshots.each do |program_id, names|
  program = Program.find_by(id: program_id) or next
  existing = program.program_pictures.map { |picture| picture.read_attribute(:picture) }

  (names.map { |name| "#{name}.jpg" } - existing).each do |file|
    File.open(Rails.root.join('public', 'images', file)) do |dark|
      File.open(Rails.root.join('public', 'images', file.sub('.jpg', '_light.jpg'))) do |light|
        program.program_pictures.create!(picture: dark, light_picture: light)
      end
    end
    added += 1
  end
end
puts "스크린샷: #{added}장 추가"
