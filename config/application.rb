require_relative "boot"

require "rails/all"

# Require the gems listed in Gemfile, including any gems
# you've limited to :test, :development, or :production.
Bundler.require(*Rails.groups)

# impressionist 2.0.0은 Rails 8에서 오토로더가 준비되기 전에 ImpressionistController를 참조해
# 부팅이 실패하므로 미리 로드한다. impressionist를 제거하면 이 줄도 함께 지운다.
require File.join(Gem.loaded_specs.fetch("impressionist").full_gem_path, "app/controllers/impressionist_controller")

module Company
  class Application < Rails::Application
    # Initialize configuration defaults for originally generated Rails version.
    config.load_defaults 7.1

    # Rails 8.1부터 컨트롤러가 없는 라우트(/login, /accounts 등)가 500이 되므로 이전처럼 404로 응답한다.
    config.action_dispatch.rescue_responses["ActionDispatch::MissingController"] = :not_found

    # Rails 8은 개발/테스트에서 라우트를 첫 요청 때 로드하는데, 그 첫 요청이 로그인이면
    # Devise 설정이 아직 준비되지 않아 인증이 실패한다. 부팅 시 라우트를 미리 로드한다.
    config.after_initialize { |app| app.routes_reloader.execute_unless_loaded }

    # Please, add to the `ignore` list any other `lib` subdirectories that do
    # not contain `.rb` files, or that should not be reloaded or eager loaded.
    # Common ones are `templates`, `generators`, or `middleware`, for example.
    config.autoload_lib(ignore: %w(assets tasks))

    # The default locale is :en and all translations from config/locales/*.rb,yml are auto loaded.
    #config.i18n.load_path += Dir[Rails.root.join('locales', '*.{rb,yml}').to_s]

    config.i18n.available_locales = [:ko, :en, :ja, :'zh-CN', :es]

    config.i18n.default_locale = :ko
    config.i18n.fallbacks = [:ko]

    config.i18n.enforce_available_locales = true
    config.active_record.default_column_serializer = JSON
    # Configuration for the application, engines, and railties goes here.
    #
    # These settings can be overridden in specific environments using the files
    # in config/environments, which are processed later.
    #
    config.time_zone = 'Seoul'

    # .env 에 아래 값이 모두 있을 때만 Azure 저장소를 쓴다. 없으면 업로드와 화면 파일을 서버에 둔다
    config.x.azure_storage = Rails.env.production? &&
      %w[FOG_PROVIDER FOG_DIRECTORY AZURE_STORAGE_ACCOUNT_NAME AZURE_STORAGE_ACCESS_KEY].all? { |key| ENV[key].present? }
    # config.eager_load_paths << Rails.root.join("extras")
  end
end
