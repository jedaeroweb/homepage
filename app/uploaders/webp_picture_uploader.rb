# 올린 이미지를 WebP 로 바꿔 저장하는 업로더의 공통 부분
class WebpPictureUploader < CarrierWave::Uploader::Base
  include CarrierWave::Vips

  WEBP_OPTIONS = { Q: 80, effort: 6, smart_subsample: true }.freeze

  process :to_webp

  def self.thumb(name, width, height)
    version(name) { process resize_to_fill: [width, height, nil, { combine_options: { saver: WEBP_OPTIONS } }] }
  end

  def to_webp
    vips! { |builder| builder.convert("webp").saver(**WEBP_OPTIONS) }
  end

  # `process convert: "webp"` 는 예전에 올린 jpg 의 주소까지 .webp 로 바꿔 버리므로, 새로 올리는 파일의 이름만 바꾼다
  def filename
    name = super
    "#{File.basename(name, ".*")}.webp" if name.present?
  end

  def extension_allowlist
    %w[jpg jpeg gif png webp]
  end
end
