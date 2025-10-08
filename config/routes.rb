Rails.application.routes.draw do
  root "sessions#new"
  
  resource :session
  resource :registration, only: [:new, :create]
  
  get "up" => "rails/health#show", as: :rails_health_check
end
