Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check
  get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker
  get "manifest" => "rails/pwa#manifest", as: :pwa_manifest

  root "home#index"
  get "about", :to =>"home#about"
  get "contact", :to =>"home#contact", :as => "contact"
  post "create_contact", :to =>"home#create_contact", :as => "create_contact"

  # devise_for :admins, controllers: {
  #   sessions: 'admins/sessions',
  #   registrations: 'admins/registrations'
  # }

   devise_for :users, controllers: {
    sessions: 'users/sessions',
    registrations: 'users/registrations'
  }

  devise_scope :user do
    get 'user/signup', to: 'users/registrations#new_user', as: 'new_user_signup'
    get 'user/login', to: 'users/sessions#new_user', as: 'new_user_login'
    get 'admin/signup', to: 'users/registrations#new_admin', as: 'new_admin_signup'
    get 'admin/login', to: 'users/sessions#new_admin', as: 'new_admin_login'

  end

  # categories routes
  resources :categories do
    resources :products
  end

  get 'cart', to: 'carts#show'
  post 'cart/add_product', to: 'carts#add_product', as: 'add_product'
  patch 'cart/update_quantity', to: 'carts#update_quantity', as: 'update_quantity'
  delete 'cart/clear', to: 'carts#clear_cart', as: 'clear_cart'
  delete 'cart/remove_product', to: 'carts#remove_product', as: 'remove_cart_product'
  get 'cart/place_order', to: 'carts#place_order_view', as: 'place_order_view'
  post 'cart/place_order_update', to: 'carts#place_order', as: 'place_order_update'
  get 'order/bill', to: 'carts#bill', as: 'bill'
  get 'order/bill_pdf', to: 'carts#bill_pdf', as: 'bill_pdf'

# Order routes
 resources :orders, only: [:new, :create] do
    member do
      get 'bill'
      # get 'bill_pdf'
    end
  end
# ------------------------------ admin dashboard routes -------------------------------
 namespace :admin do
  get 'dashboard', to: 'dashboard#index'
  get 'discount', to: 'dashboard#discount'
  post 'update_discount', to: 'dashboard#update_discount'
  get 'contacts', to: 'dashboard#contact_index', as: "contacts"
  delete 'contacts/:id', to: 'dashboard#contact_destroy', as: "contact_destroy"
  get 'customers', to: 'dashboard#customers', as: 'customers'

  get 'orders', to: 'carts#order_view', as: 'orders'
  delete 'order/:id', to: 'carts#order_destroy', as: 'order_delete'
  post 'order/delivered/:id', to: 'carts#delivered_order_button', as: 'delivered_order'
  get 'delivered_orders', to: 'carts#delivered_order_view', as: 'delivered_orders'
  delete 'delivered_orders/:id', to: 'carts#delivered_order_destroy', as: 'delivered_order_delete'

  resources :categories do
    resources :products
  end

  # resources :orders, only: [:index, :show, :destroy] do 
  #   member do
  #     post 'delivered_order'
  #   end
  # end

  # resources :delivered_orders, only: [:index, :destroy]
  end
end
