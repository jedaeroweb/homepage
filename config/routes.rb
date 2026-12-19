Rails.application.routes.draw do
  # 예전 한국어 주소 /ko 는 접두어 없는 주소로
  get 'ko(/*path)', to: redirect(status: 301) { |params, _| "/#{params[:path]}" }, format: false

  # 공개 화면: 한국어는 /programs, 다른 언어는 /en/programs 처럼 앞에 언어가 붙는다 (LocalePaths)
  scope '(:locale)', locale: LocalePaths::PATTERN do
    root 'home#index'
    get 'feed', to: 'home#feed'

    resources :faqs, only: [:index, :show]

    # 사용법: 문서가 하나뿐이라 단수 리소스 (/manual)
    resource :manual, only: [:show] do
      get :react
    end

    resources :contacts, only: [:index, :create, :show]

    get 'intro', to: 'intro#company', as: 'intro'
    get 'intro/service', to: 'intro#service', as: 'intro_service'
    get 'intro/program', to: 'intro#program', as: 'intro_program'

    resources :programs
    resources :orders, only: [:index, :new, :create, :show]
    resources :reports
    resources :notices
    resources :sitemap

    to_orders = lambda do |key|
      redirect(status: 301) { |params, _| "#{LocalePaths.localize('/orders', LocalePaths.locale_for(params[:locale]))}?#{key}=#{params[:id]}" }
    end
    get 'product_categories/:id', to: to_orders.call(:product_category), as: :product_category
    get 'products/:id', to: to_orders.call(:product)

    get 'install', to: 'programs#install', as: 'program_install'
  end

  resources :accounts
  resources :accounts_products
  resources :accounts_product_categories
  resources :users

  devise_for :admins, :controllers => { :sessions => "admins/sessions",:registrations => "admins/registrations" }, :path_names =>  {:sign_up=>'new',:sign_in => 'login', :sign_out => 'logout'}
  devise_for :users, :controllers => {:omniauth_callbacks=>'users/omniauth_callbacks', :sessions => "users/sessions",:registrations => "users/registrations",:passwords => "users/passwords"}, :path_names =>  {:sign_up=>'new',:sign_in => 'login', :sign_out => 'logout'}
  devise_scope :user do
    get '/login', to: 'users/sessions#new', as: :login_redirect
    delete '/logout', to: 'users/sessions#destroy', as: :logout_redirect
  end

  # 관리자
  namespace :admin do
    root to: 'home#index'

    resources :contacts
    resources :users
    resources :product_categories do
      patch :toggle_enable, on: :member
    end
    resources :products do
      patch :toggle_enable, on: :member
    end
    resources :programs do
      patch :toggle_enable, on: :member
    end
    resources :orders
    resources :notices
    resources :faq_categories
    resources :faqs
  end
end
