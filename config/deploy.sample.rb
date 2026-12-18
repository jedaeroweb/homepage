
set :application, "your_name"
set :repo_url, "git@github.com:jedaeroweb/homepage.git"
set :branch, "main"

# Default deploy_to directory is /var/www/my_app_name
set :deploy_to, "your_path"

# Default value for :format is :airbrussh.
# set :format, :airbrussh

# You can configure the Airbrussh format using :format_options.
# These are the defaults.
# set :format_options, command_output: true, log_file: "log/capistrano.log", color: :auto, truncate: :auto

# Default value for :pty is false
#set :pty, true
set :rbenv_type, :user
set :rbenv_ruby, "3.3.4"
set :ssh_options, verify_host_key: :never
# rbenv shim(/usr/bin/ruby, /usr/bin/passenger 가 가리킴)은 서버에서 root 가 rbenv 를 쓰면 /root/.rbenv 를 보도록
# 다시 만들어져 deploy 계정에서 깨진다. shim 을 거치지 않도록 실제 ruby 경로를 PATH 맨 앞에 둔다.
set :default_env, {
  'NODE_OPTIONS' => '--openssl-legacy-provider',
  'PATH' => "$HOME/.rbenv/versions/#{fetch(:rbenv_ruby)}/bin:$PATH"
}
# PATH 때문에 gem 쪽 passenger-config 가 잡히지 않도록, nginx 와 버전이 같은 패키지 것을 지정한다
set :passenger_restart_command, '/usr/bin/passenger-config restart-app'
set :bundle_path, '/usr/local/bundle'

# Default value for :linked_files is []
append :linked_files, "config/database.yml", "config/master.key", ".env", ".ruby-version"

# Default value for linked_dirs is []
append :linked_dirs, "log", "tmp/pids", "tmp/cache", "tmp/sockets", "public/uploads"

# Default value for default_env is {}
# set :default_env, { path: "/opt/ruby/bin:$PATH" }

# Default value for local_user is ENV['USER']
# set :local_user, -> { `git config user.name`.chomp }

# Default value for keep_releases is 5
set :keep_releases, 3

namespace :rbenv do
  desc "Run rbenv rehash"
  task :rehash do
    on roles(:app) do
      execute "~/.rbenv/bin/rbenv", "rehash"
    end
  end
end

after 'bundler:install', 'rbenv:rehash'

# Uncomment the following to require manually verifying the host key before first deploy.
# set :ssh_options, verify_host_key: :secure

namespace :deploy do
  after :restart, :clear_cache do
    on roles(:web), in: :groups, limit: 3, wait: 10 do
      # Here we can do anything such as:
      within release_path do
        execute "#{release_path}/bin/rake", 'tmp:clear'
      end
    end
  end

  desc 'Submit changed URLs to IndexNow (Bing, Naver)'
  task :submit_indexnow do
    on primary(:app) do
      within release_path do
        with rails_env: (fetch(:rails_env) || fetch(:stage)) do
          execute "#{release_path}/bin/rake", 'indexnow:submit'
        end
      end
    end
  end

  desc 'Refresh sitemap'
  task :refresh_sitemap do
    on roles(:app), in: :sequence, wait: 1 do
      within release_path do
        with rails_env: (fetch(:rails_env) || fetch(:stage)) do
          execute "#{release_path}/bin/rake", 'sitemap:refresh'
        end
      end
    end
  end

  after :finishing, 'deploy:refresh_sitemap'
  after 'deploy:refresh_sitemap', 'deploy:submit_indexnow'
  after :finishing, 'deploy:cleanup'
end
