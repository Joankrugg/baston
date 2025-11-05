Rails.application.routes.draw do
  root "pages#home"
  resources :articles
  resources :comments, only: [:create]
end
