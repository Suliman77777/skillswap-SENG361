Rails.application.routes.draw do
  root "skills#index"

  resources :skills, only: [:index, :new, :create]
  resources :sessions, only: [:index, :new, :create] do
    member do
      patch :approve
      patch :complete
    end
  end
end