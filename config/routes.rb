Rails.application.routes.draw do
  root "sessions#new"
  
  resource :session, only: [:new, :create, :destroy]
  resource :registration, only: [:new, :create]
  get "profile", to: "users#show"
  
  resources :courses
  
  get "up" => "rails/health#show", as: :rails_health_check
end
