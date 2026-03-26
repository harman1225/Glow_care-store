Rails.application.routes.draw do
  devise_for :admin_users, ActiveAdmin::Devise.config
  ActiveAdmin.routes(self)
  root "home#index"

  # Products (for details page)
  resources :products, only: [:show]

  # Cart (session based)
  get "cart", to: "carts#show"
  post "cart/add/:id", to: "carts#add", as: "add_to_cart"
  post "cart/remove/:id", to: "carts#remove", as: "remove_from_cart"
  post "cart/update/:id", to: "carts#update", as: "update_cart"

  # Checkout
  resources :orders, only: [:new, :create]

  # Devise login (ONLY if installed)
  devise_for :users
end