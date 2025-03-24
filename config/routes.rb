Rails.application.routes.draw do
  devise_for :users
  root "static_pages#home"

  resources :books do
    resources :reviews, only: [ :create, :destroy ]
  end
end
