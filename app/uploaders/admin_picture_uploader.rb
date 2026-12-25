class AdminPictureUploader < WebpPictureUploader
  def size_range
    1.byte..1.megabytes
  end

  # Override the directory where uploaded files will be stored.
  # This is a sensible default for uploaders that are meant to be mounted:
  def store_dir
    dir = "#{model.class.to_s.underscore}/#{model.id}"
    self.class.storage == CarrierWave::Storage::File ? "uploads/#{dir}" : dir
  end

  # Provide a default URL as a default if there hasn't been a file uploaded:
  # def default_url
  #   "/images/fallback/" + [version_name, "default.png"].compact.join('_')
  # end

  # Create different versions of your uploaded files:
  thumb :small_thumb, 50, 50
  thumb :medium_thumb, 100, 100
  thumb :large_thumb, 400, 300

  # Override the filename of the uploaded files:
  # Avoid using model.id or version_name here, see uploader/store.rb for details.
  # def filename
  #   "something.jpg" if original_filename
  # end

end
