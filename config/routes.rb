Rails.application.routes.draw do
  devise_for :users
  resources :products
  resources :orders
  root "products#index"
end

