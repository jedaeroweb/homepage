Rails.application.routes.draw do
  root 'home#index'
  get 'feed',:to=>'home#feed'

  get 'en', :to=> 'home#index',:defaults => { :locale => 'en'}
  get 'ko', :to=> 'home#index',:defaults => { :locale => 'ko'}
  get 'ch', :to=> 'home#index',:defaults => { :locale => 'zh-CN'}
  get 'ja', :to=> 'home#index',:defaults => { :locale => 'ja'}
  get 'es', :to=> 'home#index',:defaults => { :locale => 'es'}

  #faqs
  resources :faqs, only:[:index,:show]

  #manual (문서가 하나뿐이라 단수 리소스: /manual)
  resource :manual, only:[:show] do
    get :react
  end

  #contacts
  resources :contacts, only:[:index,:create, :show]
  get "/contacts/new", to: redirect("/contacts")

  #intro
  get 'intro', :to=>'intro#company', as: 'intro'
  get 'intro/service', :to=>'intro#service', as: 'intro_service'
  get 'intro/program', :to=>'intro#program', as: 'intro_program'

  resources :programs
  resources :accounts
  resources :accounts_products
  resources :accounts_product_categories
  resources :orders
  resources :reports
  resources :notices
  resources :users, :sitemap

  get "product_categories/:id",
      to: redirect(status: 301) { |params, _|
        "/orders?product_category=#{params[:id]}"
      },
      as: :product_category

  get "products/:id", to: redirect(status: 301) { |params, _req|
    "/orders?product=#{params[:id]}"
  }


  get 'install', :to=>'programs#install', as: 'program_install'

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
