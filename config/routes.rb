Rails.application.routes.draw do
  devise_for :users
  resources :profiles
  resources :products
  resources :categories
  resources :details
  resources :invoices
  root to: "products#index" 
end
