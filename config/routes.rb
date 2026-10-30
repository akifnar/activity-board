Rails.application.routes.draw do
  root "listings#index"

  resources :listings
  resources :users, only: %i[new create show]
  resource :profile, only: %i[edit update]
  resource :session, only: %i[new create destroy]

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  get "up" => "rails/health#show", as: :rails_health_check
end
