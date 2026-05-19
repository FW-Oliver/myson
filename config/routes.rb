Rails.application.routes.draw do
  get "users/index"
  get "users/edit"
  get "users/update"
  devise_for :users

  resources :users,
  only: [:index, :edit, :update]

  resources :instruments do
    collection do
      post :import
      get :export
    end
  end

  root "instruments#index"
end
