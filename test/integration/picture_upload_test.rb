require "test_helper"

# 이미지 업로드: 확장자 제한, 썸네일 생성, 본문 첨부 이미지 변환
class PictureUploadTest < ActiveSupport::TestCase
  UPLOADERS = [AdminPictureUploader, ProductPictureUploader, ProgramPictureUploader, UserPictureUploader].freeze
  Record = Struct.new(:id)

  setup do
    @dir = Dir.mktmpdir
    @png = File.join(@dir, "sample.png")
    Magick::Image.new(1200, 900).write(@png)
  end

  teardown { FileUtils.remove_entry(@dir) }

  test "이미지가 아닌 확장자는 거부한다" do
    path = File.join(@dir, "evil.html")
    File.write(path, "<script>alert(1)</script>")

    UPLOADERS.each do |klass|
      error = assert_raises(CarrierWave::IntegrityError, klass.name) do
        File.open(path) { |file| klass.new(Record.new(1), :picture).cache!(file) }
      end
      assert_no_match(/translation missing/i, error.message)
    end
  end

  test "이미지를 올리면 썸네일을 정해진 크기로 만든다" do
    UPLOADERS.each do |klass|
      uploader = klass.new(Record.new(1), :picture)
      File.open(@png) { |file| uploader.cache!(file) }

      expected = klass.in?([AdminPictureUploader, UserPictureUploader]) ? [50, 50] : [150, 150]
      thumb = Magick::Image.ping(uploader.small_thumb.path).first
      assert_equal expected, [thumb.columns, thumb.rows], klass.name
    ensure
      uploader&.remove!
    end
  end

  test "본문 첨부 이미지를 화면용 크기로 줄인다" do
    blob = File.open(@png) { |file| ActiveStorage::Blob.create_and_upload!(io: file, filename: "sample.png") }
    image = blob.representation(resize_to_limit: [800, 600]).processed.image

    image.blob.open do |file|
      resized = Magick::Image.ping(file.path).first
      assert_equal [800, 600], [resized.columns, resized.rows]
    end
  ensure
    blob&.purge
  end
end
