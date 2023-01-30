Rails.application.routes.draw do
  resources :banners
  resources :faqs
  resources :canopy_and_fences
  resources :canopy_and_fence_categories
  resources :interior_and_landscapes
  resources :house_development_items
  resources :house_development_categories
  resources :house_developments
  resources :house_repairment_items
  resources :house_repairment_categories
  resources :house_repairments
  constraints subdomain: "admin" do
    devise_for :users

    # root to: "home#index", as: :subdomain_root
    root to: "dashboard#index", as: :subdomain_root
    resources :architecture_design_categories
    resources :architecture_designs do
      resources :architecture_design_items
    end
  end

  get '/developer', to: 'home#developer'
  get '/products', to: 'home#products'
  get '/product', to: 'home#product'
  get '/investment', to: 'home#investment'
  get '/whatsapp', to: 'home#whatsapp'

  scope :service_solution do
    get '/', to: 'home#service_solution', as: 'service_solution'
    get '/architecture_designs', to: 'home#architecture_designs', as: 'architecture_designs_service_solutions'

    get '/interior_and_landscapes', to: 'home#interior_and_landscapes', as: 'interior_and_landscape_service_solutions'
    get '/interior_and_landscape/:id', to: 'home#interior_and_landscape_details', as: 'interior_and_landscape_service_solution'
    
    get '/development_and_repairments', to: 'home#development_and_repairments', as: 'development_and_repairment_service_solutions'

    get '/servis_tukang', to: 'home#servis_tukang', as: 'servis_tukang_service_solutions'
    
    get '/fence_and_canopies', to: 'home#fence_and_canopies', as: 'fence_and_canopies_service_solutions'
    get '/fence_and_canopies/:id', to: 'home#fence_and_canopy_details', as: 'fence_and_canopy_service_solution'
  end

  root to: "home#index"
end
