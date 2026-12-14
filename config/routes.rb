Rails.application.routes.draw do

  resources :notices

  get "top/index"

  devise_for :users

  get "notices/index"

  get "menus/index"

  get "menus/show"

  root "top#index"

  patch "products/sort", to: "products#sort"
  resources :products

  get "menu", to: "menus#index"
  get "menu/:id", to: "menus#show", as: "menu_product"

  resources :notices, only: [:index]

  devise_for :admins,
    skip: [:registrations],
    controllers: {
      sessions: "admins/sessions"
    }

  # 商品の並び順保存
  

end