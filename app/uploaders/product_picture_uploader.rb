class ProductPictureUploader < WebpPictureUploader
  # Override the directory where uploaded files will be stored.
  # This is a sensible default for uploaders that are meant to be mounted:
  def store_dir
    return "uploads/#{model.class.to_s.underscore}/#{model.id}"
  end

  def size_range
    1.byte..5.megabytes
  end

  # Provide a default URL as a default if there hasn't been a file uploaded:
  # def default_url
  #   "/images/fallback/" + [version_name, "default.png"].compact.join('_')
  # end

  # Create different versions of your uploaded files:
  thumb :small_thumb, 150, 150
  thumb :medium_thumb, 300, 300
  thumb :large_thumb, 800, 600

  # Override the filename of the uploaded files:
  # Avoid using model.id or version_name here, see uploader/store.rb for details.
  # def filename
  #   "something.jpg" if original_filename
  # end
end
