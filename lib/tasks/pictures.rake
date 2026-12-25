namespace :pictures do
  desc '이미 올린 이미지를 WebP 로 바꾼다. 바뀐 것은 건너뛰므로 여러 번 실행해도 된다'
  task webp: :environment do
    { ProgramPicture => %i[picture light_picture], ProductPicture => %i[picture], AdminPicture => %i[picture] }.each do |model, columns|
      converted = 0
      model.find_each do |record|
        columns.each do |column|
          name = record.read_attribute(column)
          next if name.blank? || File.extname(name).casecmp?('.webp')

          Dir.mktmpdir do |dir|
            path = File.join(dir, name)
            File.binwrite(path, record.public_send(column).read)
            # 저장이 끝나면 CarrierWave 가 예전 파일과 썸네일을 지운다
            File.open(path) { |file| record.update!(column => file) }
          end
          converted += 1
        rescue StandardError => e
          warn "#{model.name} #{record.id} #{column} (#{name}): #{e.class} #{e.message}"
          record.reload
        end
      end
      puts "#{model.name}: #{converted}개 변환"
    end
  end
end
