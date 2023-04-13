Rails.application.routes.draw do
  resources :banner_services
  resources :user_offers
  resources :banners
  constraints subdomain: "admin" do
    devise_for :users

    root to: "dashboard#index", as: :subdomain_root
    resources :architecture_designs do
      resources :architecture_design_items
    end
    resources :architecture_design_categories
    resources :canopy_and_fences
    resources :canopy_and_fence_categories
    resources :interior_and_landscapes
    resources :house_development_items
    resources :house_development_categories
    resources :house_developments
    resources :house_repairment_items
    resources :house_repairment_categories
    resources :house_repairments
    resources :carousels
  end

  get '/architecture_designs', to: 'home#architecture_designs', as: 'home_architecture_designs'

  get '/interior_and_landscapes', to: 'home#interior_and_landscapes', as: 'home_interior_and_landscapes'
  get '/interior_and_landscapes/:id', to: 'home#interior_and_landscape_details', as: 'home_interior_and_landscape'
  
  get '/development_and_repairments', to: 'home#development_and_repairments', as: 'home_development_and_repairments'

  get '/servis_tukang', to: 'home#servis_tukang', as: 'home_servis_tukang'
  
  get '/fence_and_canopies', to: 'home#fence_and_canopies', as: 'home_fence_and_canopies'
  get '/fence_and_canopies/:id', to: 'home#fence_and_canopy_details', as: 'home_fence_and_canopy'
  get '/whatsapp', to: 'home#whatsapp'

  root to: "home#index"
end
