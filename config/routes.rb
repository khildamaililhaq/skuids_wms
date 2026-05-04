Rails.application.routes.draw do
  get "dashboard/index"
  resources :transactions
  resources :invoices do
    patch :pay, on: :member
  end
  resources :purchase_orders
  resources :stock_movements
  resources :project_executions do
    member do
      get :track_progress
    end
  end
  resources :project_execution_works, only: [ :update ]
  resources :project_inquiries do
    patch :change_status, on: :member
    get :pdf, on: :member
  end
  resources :customers
  resources :work_types
  resources :suppliers
  resources :materials
  devise_for :users
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  root "dashboard#index"
end
