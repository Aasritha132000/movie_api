Rails.application.routes.draw do
  post '/register', to: 'auth#register'
  post '/login', to: 'auth#login'

  resources :categories
  resources :movies do
  post :add_actor, on: :member
end
  resources :reviews
  resources :actors
  resources :heroines
end
