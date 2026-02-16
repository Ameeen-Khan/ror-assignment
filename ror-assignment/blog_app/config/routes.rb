Rails.application.routes.draw do
  devise_for :users
  mount Rswag::Ui::Engine => '/api-docs'
  mount Rswag::Api::Engine => '/api-docs'
  get "up" => "rails/health#show", as: :rails_health_check

  resources :blogs do
    collection do
      get :published
      get :unpublished
    end
    member do
      patch :publish
    end
    resources :comments
  end

  resources :users, only: [:index, :show, :new, :create, :edit, :update]
end

