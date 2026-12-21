# 사용법(/manual) 화면의 명령어와 설정 예시. 언어와 상관없이 같으므로 번역 파일이 아닌 여기에 둔다.
module ManualsHelper
  MANUAL_SECTIONS = [
    [:download, :download], [:install, :package], [:database, :database], [:setup, :layers],
    [:customize, :settings], [:run, :app_window], [:deploy, :server], [:trouble, :wrench]
  ].freeze

  MANUAL_JS_SECTIONS = [
    [:download, :download], [:install, :package], [:run, :app_window], [:deploy, :server], [:trouble, :wrench]
  ].freeze

  MANUAL_CODES = {
    quick: <<~'CODE',
      git clone https://github.com/jedaeroweb/homepage.git
      cd homepage
      bundle config set --local without production
      bundle install
      yarn install && yarn build:css
      bin/rails db:create db:migrate db:seed
      bin/rails server
    CODE
    clone: <<~'CODE',
      git clone https://github.com/jedaeroweb/homepage.git
      cd homepage
    CODE
    fork_first: <<~'CODE',
      git config --global user.name "YOUR_NAME"
      git config --global user.email "YOUR_EMAIL"
      gh auth login
    CODE
    fork_save: <<~'CODE',
      git add .
      git commit -m "Customize my site"
      git push
    CODE
    fork_update: <<~'CODE',
      git fetch upstream
      git merge upstream/main
      git push
    CODE
    packages_ubuntu: <<~'CODE',
      sudo apt update
      sudo apt install -y git curl build-essential pkg-config \
        libssl-dev libreadline-dev zlib1g-dev libyaml-dev libffi-dev libgmp-dev \
        libsqlite3-dev libmagickwand-dev libvips nodejs npm
      sudo npm install -g yarn
    CODE
    packages_mac: <<~'CODE',
      xcode-select --install
      brew install git rbenv ruby-build node yarn imagemagick vips pkg-config
    CODE
    packages_windows: <<~'CODE',
      wsl --install -d Ubuntu
    CODE
    rbenv: <<~'CODE',
      git clone https://github.com/rbenv/rbenv.git ~/.rbenv
      git clone https://github.com/rbenv/ruby-build.git ~/.rbenv/plugins/ruby-build
      echo 'eval "$(~/.rbenv/bin/rbenv init - bash)"' >> ~/.bashrc
      source ~/.bashrc
    CODE
    ruby: <<~'CODE',
      rbenv install 3.3.8
      rbenv local 3.3.8
      ruby -v
    CODE
    rails: <<~'CODE',
      gem install bundler
      bundle config set --local without production
      bundle install
      yarn install
      bin/rails -v
    CODE
    sqlite_yml: <<~'CODE',
      default: &default
        adapter: sqlite3
        pool: <%= ENV.fetch("RAILS_MAX_THREADS") { 5 } %>
        timeout: 5000

      development:
        <<: *default
        database: storage/development.sqlite3
    CODE
    mysql_install: <<~'CODE',
      sudo apt install -y mysql-server default-libmysqlclient-dev
      sudo mysql
    CODE
    mysql_user: <<~'CODE',
      CREATE USER 'homepage'@'localhost' IDENTIFIED BY 'your_password';
      GRANT ALL PRIVILEGES ON `homepage\_%`.* TO 'homepage'@'localhost';
      EXIT;
    CODE
    mysql_gem: <<~'CODE',
      sed -i "/gem 'mysql2'/d" Gemfile
      echo 'gem "mysql2"' >> Gemfile
      bundle install
    CODE
    mysql_yml: <<~'CODE',
      default: &default
        adapter: mysql2
        encoding: utf8mb4
        pool: <%= ENV.fetch("RAILS_MAX_THREADS") { 5 } %>
        host: localhost
        username: homepage
        password: <%= ENV.fetch("DB_PASSWORD") { "your_password" } %>

      development:
        <<: *default
        database: homepage_development

      test:
        <<: *default
        database: homepage_test

      production:
        <<: *default
        database: homepage_production
    CODE
    pg_install: <<~'CODE',
      sudo apt install -y postgresql libpq-dev
      sudo -u postgres psql
    CODE
    pg_user: <<~'CODE',
      CREATE ROLE homepage LOGIN CREATEDB PASSWORD 'your_password';
      \q
    CODE
    pg_gem: "bundle add pg\n",
    pg_yml: <<~'CODE',
      default: &default
        adapter: postgresql
        encoding: unicode
        pool: <%= ENV.fetch("RAILS_MAX_THREADS") { 5 } %>
        host: localhost
        username: homepage
        password: <%= ENV.fetch("DB_PASSWORD") { "your_password" } %>

      development:
        <<: *default
        database: homepage_development

      test:
        <<: *default
        database: homepage_test

      production:
        <<: *default
        database: homepage_production
    CODE
    mssql_install: <<~'CODE',
      sudo docker run -d --name homepage-mssql --restart unless-stopped \
        -e ACCEPT_EULA=Y -e MSSQL_PID=Express -e 'MSSQL_SA_PASSWORD=Your_password1' \
        -p 127.0.0.1:1433:1433 -v homepage-mssql:/var/opt/mssql \
        mcr.microsoft.com/mssql/server:2022-latest
    CODE
    mssql_login: "sudo docker exec -it homepage-mssql /opt/mssql-tools18/bin/sqlcmd -C -S localhost -U sa\n",
    mssql_user: <<~'CODE',
      CREATE LOGIN homepage WITH PASSWORD = 'Your_password1';
      ALTER SERVER ROLE dbcreator ADD MEMBER homepage;
      GO
      EXIT
    CODE
    mssql_gem: "bundle add activerecord-sqlserver-adapter\n",
    mssql_yml: <<~'CODE',
      default: &default
        adapter: sqlserver
        pool: <%= ENV.fetch("RAILS_MAX_THREADS") { 5 } %>
        host: localhost
        username: homepage
        password: <%= ENV.fetch("DB_PASSWORD") { "Your_password1" } %>

      development:
        <<: *default
        database: homepage_development

      test:
        <<: *default
        database: homepage_test

      production:
        <<: *default
        database: homepage_production
    CODE
    db_create: "bin/rails db:create\n",
    db_migrate: "bin/rails db:migrate\n",
    db_seed: "bin/rails db:seed\n",
    db_reset: "bin/rails db:drop db:create db:migrate db:seed\n",
    server: <<~'CODE',
      yarn build:css
      bin/rails server
    CODE
    server_port: "bin/rails server -p 3001\n",
    dns: <<~'CODE',
      A    example.com        203.0.113.10
      A    www.example.com    203.0.113.10
    CODE
    deploy_packages: <<~'CODE',
      sudo apt install -y nginx redis-server certbot python3-certbot-nginx default-libmysqlclient-dev
    CODE
    deploy_code: <<~'CODE',
      sudo mkdir -p /var/www/homepage
      sudo chown $USER /var/www/homepage
      git clone https://github.com/jedaeroweb/homepage.git /var/www/homepage
      cd /var/www/homepage
      rbenv local 3.3.8
      bundle config set --local without 'development test'
      bundle install
      yarn install
    CODE
    deploy_env: <<~'CODE',
      echo "SECRET_KEY_BASE=$(openssl rand -hex 64)" > .env
      echo "DB_PASSWORD=your_password" >> .env
      chmod 600 .env
    CODE
    deploy_db: <<~'CODE',
      export RAILS_ENV=production
      bin/rails db:create db:migrate db:seed
      bin/rails assets:precompile
    CODE
    deploy_systemd: <<~'CODE',
      [Unit]
      Description=Homepage (Puma)
      After=network.target redis-server.service

      [Service]
      User=ubuntu
      WorkingDirectory=/var/www/homepage
      Environment=RAILS_ENV=production
      ExecStart=/home/ubuntu/.rbenv/shims/bundle exec puma -C config/puma.rb -b tcp://127.0.0.1:3000
      Restart=always

      [Install]
      WantedBy=multi-user.target
    CODE
    deploy_start: <<~'CODE',
      sudo systemctl daemon-reload
      sudo systemctl enable --now homepage
      sudo systemctl status homepage
    CODE
    deploy_nginx: <<~'CODE',
      server {
        listen 80;
        server_name example.com;
        return 301 http://www.example.com$request_uri;
      }

      server {
        listen 80;
        server_name www.example.com;
        client_max_body_size 10m;

        location / {
          proxy_pass http://127.0.0.1:3000;
          proxy_set_header Host $host;
          proxy_set_header X-Real-IP $remote_addr;
          proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
          proxy_set_header X-Forwarded-Proto $scheme;
        }
      }
    CODE
    deploy_passenger_install: <<~'CODE',
      sudo apt install -y gnupg ca-certificates curl lsb-release
      curl -fsSL https://oss-binaries.phusionpassenger.com/auto-software-signing-gpg-key-2025.txt | \
        gpg --dearmor | sudo tee /etc/apt/trusted.gpg.d/phusion.gpg > /dev/null
      echo "deb https://oss-binaries.phusionpassenger.com/apt/passenger $(lsb_release -cs) main" | \
        sudo tee /etc/apt/sources.list.d/passenger.list
      sudo apt update
      sudo apt install -y libnginx-mod-http-passenger
      sudo systemctl restart nginx
      sudo passenger-config validate-install --auto
    CODE
    deploy_passenger_nginx: <<~'CODE',
      server {
        listen 80;
        server_name example.com;
        return 301 http://www.example.com$request_uri;
      }

      server {
        listen 80;
        server_name www.example.com;
        client_max_body_size 10m;

        root /var/www/homepage/public;
        passenger_enabled on;
        passenger_app_env production;
        passenger_ruby /home/ubuntu/.rbenv/versions/3.3.8/bin/ruby;
      }
    CODE
    deploy_https: <<~'CODE',
      sudo ln -s /etc/nginx/sites-available/homepage /etc/nginx/sites-enabled/
      sudo nginx -t && sudo systemctl reload nginx
      sudo certbot --nginx -d example.com -d www.example.com
    CODE
    deploy_update: <<~'CODE',
      cd /var/www/homepage
      git pull
      bundle install && yarn install
      RAILS_ENV=production bin/rails db:migrate assets:precompile
    CODE
    deploy_restart_puma: "sudo systemctl restart homepage\n",
    deploy_restart_passenger: "touch /var/www/homepage/tmp/restart.txt\n",

    # React·Next.js (/manual/react)
    js_quick: <<~'CODE',
      git clone https://github.com/jedaeroweb/numerical_analysis_web.git
      cd numerical_analysis_web
      npm ci
      npm run dev
    CODE
    js_clone_react: <<~'CODE',
      git clone https://github.com/jedaeroweb/numerical_analysis_web.git
      cd numerical_analysis_web
    CODE
    js_clone_next: <<~'CODE',
      git clone https://github.com/jedaeroweb/parcel_sorter_web.git
      cd parcel_sorter_web
    CODE
    js_node_ubuntu: <<~'CODE',
      sudo apt update
      sudo apt install -y git curl
      curl -fsSL https://deb.nodesource.com/setup_24.x | sudo -E bash -
      sudo apt install -y nodejs
      node -v
    CODE
    js_node_mac: <<~'CODE',
      brew install git node@24
      brew link --overwrite node@24
      node -v
    CODE
    js_node_windows: <<~'CODE',
      winget install Git.Git
      winget install OpenJS.NodeJS.LTS
    CODE
    js_install_react: "npm ci\n",
    js_install_next: "npm install --no-package-lock\n",
    js_run: "npm run dev\n",
    js_port_react: "npm run dev -- --port 5174\n",
    js_port_next: "npm run dev -- -p 3001\n",
    js_deploy_packages: "sudo apt install -y nginx certbot python3-certbot-nginx\n",
    js_deploy_react_code: <<~'CODE',
      sudo mkdir -p /var/www/calculator
      sudo chown $USER /var/www/calculator
      git clone https://github.com/jedaeroweb/numerical_analysis_web.git /var/www/calculator
      cd /var/www/calculator
    CODE
    js_deploy_react_build: <<~'CODE',
      echo "SITE_URL=https://www.example.com" > .env
      npm ci
      npm run build
    CODE
    js_deploy_react_nginx: <<~'CODE',
      server {
        listen 80;
        server_name example.com;
        return 301 http://www.example.com$request_uri;
      }

      server {
        listen 80;
        server_name www.example.com;

        root /var/www/calculator/dist;
        index index.html;
        charset utf-8;

        location / {
          try_files $uri $uri/ =404;
          add_header Cache-Control "no-cache";
        }

        location /assets/ {
          try_files $uri =404;
          add_header Cache-Control "public, max-age=31536000, immutable";
        }
      }
    CODE
    js_deploy_next_code: <<~'CODE',
      sudo mkdir -p /var/www/sorter
      sudo chown $USER /var/www/sorter
      git clone https://github.com/jedaeroweb/parcel_sorter_web.git /var/www/sorter
      cd /var/www/sorter
    CODE
    js_deploy_next_build: <<~'CODE',
      sed -i 's#https://sorter.jedaeroweb.co.kr#https://www.example.com#' src/seo.ts
      echo "APP_ENV=production" > .env
      npm install --no-package-lock
      npm run build
    CODE
    js_deploy_next_systemd: <<~'CODE',
      [Unit]
      Description=Parcel sorter (Next.js)
      After=network.target

      [Service]
      User=ubuntu
      WorkingDirectory=/var/www/sorter
      Environment=NODE_ENV=production
      ExecStart=/usr/bin/npm start -- -H 127.0.0.1 -p 3001
      Restart=always

      [Install]
      WantedBy=multi-user.target
    CODE
    js_deploy_next_start: <<~'CODE',
      sudo systemctl daemon-reload
      sudo systemctl enable --now sorter
      sudo systemctl status sorter
    CODE
    js_deploy_next_nginx: <<~'CODE',
      server {
        listen 80;
        server_name example.com;
        return 301 http://www.example.com$request_uri;
      }

      server {
        listen 80;
        server_name www.example.com;

        location / {
          proxy_pass http://127.0.0.1:3001;
          proxy_set_header Host $host;
          proxy_set_header X-Real-IP $remote_addr;
          proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
          proxy_set_header X-Forwarded-Proto $scheme;
        }
      }
    CODE
    js_deploy_https: <<~'CODE',
      sudo ln -s /etc/nginx/sites-available/mysite /etc/nginx/sites-enabled/
      sudo nginx -t && sudo systemctl reload nginx
      sudo certbot --nginx -d example.com -d www.example.com
    CODE
    js_update_react: <<~'CODE',
      cd /var/www/calculator
      git pull
      npm ci && npm run build
    CODE
    js_update_next: <<~'CODE'
      cd /var/www/sorter
      git pull
      npm install --no-package-lock && npm run build
      sudo systemctl restart sorter
    CODE
  }.freeze

  # 복사 버튼이 달린 코드 상자. label: 파일 경로나 "터미널" 같은 제목
  def manual_code(key, label: t('manual.terminal'))
    render 'manuals/code', code: MANUAL_CODES.fetch(key).chomp, label: label
  end

  # fork한 저장소를 받고 원본을 upstream으로 등록하는 명령
  def manual_fork_code(repo, label: t('manual.terminal'))
    code = <<~CODE.chomp
      git clone https://github.com/YOUR_ID/#{repo}.git
      cd #{repo}
      git remote add upstream https://github.com/jedaeroweb/#{repo}.git
    CODE
    render 'manuals/code', code: code, label: label
  end
end
