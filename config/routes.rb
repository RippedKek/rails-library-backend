Rails.application.routes.draw do
  get "/health", to: "health#check"

  # Books API
  resources :books, only: [:index, :create, :show, :update, :destroy]

end
