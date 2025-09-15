# config/routes.rb
Rails.application.routes.draw do
  post '/signup', to: 'authentication#signup'
  post '/login', to: 'authentication#login'
  post "signup", to: "users#create"


  resources :organizations
end
