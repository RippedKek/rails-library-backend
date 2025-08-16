Rails.application.routes.draw do
  get "/health", to: "health#check"

  # Books API
  resources :books, only: [:index, :create, :show, :update, :destroy]

  # Member API
  get '/members', to: 'members#index'
  post '/register', to: 'members#create'
  post '/login', to: 'sessions#create'

end
