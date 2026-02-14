# config/routes.rb
Rails.application.routes.draw do
  get "storefront/index"
  devise_for :users
  
  # User Storefront
  root "storefront#index"
  resources :products, only: [:index, :show] # Public view  
  # Protected User Routes (Require Sign-in)
  resources :carts, only: [:show]
  

  # Admin Panel 
  namespace :admin do
    root to: "dashboard#index"
    resources :products
    resources :orders do
      member { post :stk_push }
    end
    resources :users
  end
end