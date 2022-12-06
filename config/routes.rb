Rails.application.routes.draw do
  resources :employee_roles
  devise_for :users

  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html
  root "home#index"
  get 'about/index'
  
  resources :dashboards, only: [:index]

  # Only allow one organisation to be created
  resources :organisations, only: [:edit, :update]

  # Settings
  resources :locations, except: [:show, :destroy]
  resources :suppliers, except: [:show, :destroy]
  resources :vehicles, except: [:show, :destroy]
end
