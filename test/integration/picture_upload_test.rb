require "test_helper"
require "vips"
require "rake"

# 이미지 업로드: 확장자 제한, 썸네일 생성, 본문 첨부 이미지 변환
class PictureUploadTest < ActiveSupport::TestCase
  UPLOADERS = [AdminPictureUploader, ProductPictureUploader, ProgramPictureUploader, UserPictureUploader].freeze
  Record = Struct.new(:id)

  setup do
    @dir = Dir.mktmpdir
    @png = File.join(@dir, "sample.png")
    Vips::Image.black(1200, 900, bands: 3).write_to_file(@png)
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

  test "이미지를 올리면 WebP 로 바꾸고 썸네일을 정해진 크기로 만든다" do
    UPLOADERS.each do |klass|
      uploader = klass.new(Record.new(1), :picture)
      File.open(@png) { |file| uploader.cache!(file) }

      expected = klass.in?([AdminPictureUploader, UserPictureUploader]) ? [50, 50] : [150, 150]
      assert_equal expected, webp_size(uploader.small_thumb.path), klass.name
      assert_equal [1200, 900], webp_size(uploader.path), klass.name
    ensure
      uploader&.remove!
    end
  end

  test "본문 첨부 이미지를 화면용 크기로 줄인다" do
    blob = File.open(@png) { |file| ActiveStorage::Blob.create_and_upload!(io: file, filename: "sample.png") }
    image = blob.representation(resize_to_limit: [800, 600]).processed.image

    image.blob.open do |file|
      resized = Vips::Image.new_from_file(file.path)
      assert_equal [800, 600], [resized.width, resized.height]
    end
  ensure
    blob&.purge
  end

  test "올린 파일은 webp 이름으로 저장되고 예전 jpg 는 변환하기 전에도 그대로 보인다" do
    with_upload_root do
      picture = Program.create!(title: "프로그램", description: "설명").program_pictures.create!(picture: File.open(@png))
      dir = "uploads/program_picture/#{picture.id}"
      picture = ProgramPicture.find(picture.id)
      assert_equal ["/#{dir}/sample.webp", "/#{dir}/large_thumb_sample.webp"], [picture.picture.url, picture.picture.large_thumb.url]
      assert_equal [800, 600], webp_size(picture.picture.large_thumb.path)

      # 예전에 올린 jpg
      Vips::Image.black(1000, 800, bands: 3).write_to_file(File.join(@dir, dir, "old.jpg"))
      FileUtils.touch(File.join(@dir, dir, "small_thumb_old.jpg"))
      picture.update_columns(picture: "old.jpg")
      assert_equal "/#{dir}/small_thumb_old.jpg", ProgramPicture.find(picture.id).picture.small_thumb.url

      Rails.application.load_tasks unless Rake::Task.task_defined?("pictures:webp")
      2.times { capture_io { Rake::Task["pictures:webp"].execute } }
      picture = ProgramPicture.find(picture.id)
      assert_equal "old.webp", picture.read_attribute(:picture)
      assert_equal [1000, 800], webp_size(picture.picture.path)
      assert_equal [150, 150], webp_size(picture.picture.small_thumb.path)
      assert_empty Dir[File.join(@dir, dir, "*old.jpg")]
    end
  end

  private

  def webp_size(path)
    assert_equal "RIFF", File.binread(path, 4)
    image = Vips::Image.new_from_file(path)
    assert_equal "webpload", image.get("vips-loader")
    [image.width, image.height]
  end

  # 테스트 파일이 실제 public/uploads 에 섞이지 않게 한다
  def with_upload_root
    original = ProgramPictureUploader.root
    ProgramPictureUploader.root = @dir
    yield
  ensure
    ProgramPictureUploader.root = original
  end
end
