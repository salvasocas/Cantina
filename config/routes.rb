Rails.application.routes.draw do
  resources :profiles
  resources :products
  resources :categories
  resources :details
  resources :invoices
end
