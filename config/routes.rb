Rails.application.routes.draw do
  devise_for :users
  root "pages#home"
  resources :posts do
  resource :like, only: [:create, :destroy]
end
resources :posts do
  resource :like, only: [:create, :destroy]
  resources :comments, only: [:create, :destroy]
end
end
