Rails.application.routes.draw do
  root "sessions#new"
  
  resource :session, only: [:new, :create, :destroy]
  resource :registration, only: [:new, :create]
  get "profile", to: "users#show"
  get "my_courses", to: "users#my_courses"
  get "my_students", to: "users#my_students"
  
  resources :courses do
    resources :course_reviews, only: [:create, :destroy]
  end
  resources :course_registrations, only: [:create, :destroy]
  resources :comments, only: [:create, :destroy]

  namespace :api do
    namespace :v1 do
      resources :courses, only: [:index, :show]
      resources :teachers, only: [:index, :show]
      resources :categories, only: [:index, :show, :create, :update, :destroy]
    end
  end
  
  get "up" => "rails/health#show", as: :rails_health_check
end
