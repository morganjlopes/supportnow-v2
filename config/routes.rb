Rails.application.routes.draw do  
  resources :recurring_schedules
  resources :ai_suggestions

  devise_for :users, controllers: {
    sessions: 'users/sessions',
    registrations: 'users/registrations',
    unlock: 'users/unlocks',
    passwords: 'users/passwords',
    confirmations: 'users/confirmations',
    # omniauth_callbacks: 'users/omniauth_callbacks'
  }

  scope module: 'public' do
    resources :reactions,           only: [:create]
    resources :posts,               only: [:index, :show]
    resources :entities,            only: [:index, :show]
    resources :campaigns,           only: [:index, :show, :new, :create]
    resources :user_participations, only: [:new, :destroy], path: 'subscribe'
    resources :pathway_runs,        path: 'runs'
    resources :task_offers
    resources :reminders, except: [:index]
    resources :donations, except: [:index] do 
      member do
        get :pay
        put :charge
        get :confirmation
      end
    end
    resources :gift_cards
  end
  
  namespace :users, path: '' do
    resources :chats
    resources :messages, only: [:create, :destroy]
    resources :reminders
    resources :distributions, only: [:index, :show]
    resources :donations,     only: [:index, :show]
    resources :payment_methods
    resources :gift_cards
    
    get 'feed', to: 'pages#feed'
  end
  
  namespace :admin do
    resources :topics
    resources :locations
    resources :posts
    resources :entities
    resources :social_profiles
    resources :task_types
    resources :task_lists
    resources :task_offers
    resources :tasks
    resources :users
    resources :capabilities
    resources :reactions, only: [:index, :show, :destroy]
    resources :chats
    resources :messages
    resources :workspaces
    resources :campaigns
    resources :groups
    resources :pathways
    resources :pathway_steps, except: [:index]
    resources :pathway_runs
    resources :reminders
    resources :distributions
    resources :donations, except: [:new, :create]
    resources :payment_methods
    resources :merchants
    resources :gift_cards
  end

  namespace :organizers do
    resources :workspaces do
      resources :campaigns
      resources :groups
      resources :task_lists
      resources :task_offers
      resources :tasks
      resources :users
      resources :distributions, only: [:index, :show]
      resources :donations,     only: [:index, :show]
      resources :gift_cards
      resources :updates
      resources :events
      resources :grants, only: [:index, :show]
    end
  end

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker
  
  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  get "up" => "rails/health#show", as: :rails_health_check

  # Defines the root path route ("/")
  root "admin/topics#index"
end
