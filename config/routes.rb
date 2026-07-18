Rails.application.routes.draw do
  root "home#index"
  get "home/show", to: "home#show", as: :home_show

  get    "login",  to: "sessions#new"
  post   "login",  to: "sessions#create"
  delete "logout", to: "sessions#destroy"

  resources :users, only: [:new, :create]
end
