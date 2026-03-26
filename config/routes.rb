Rails.application.routes.draw do
  devise_for :users,
    path: 'api/v1/auth',
    path_names: {
      sign_in: 'login',
      sign_out: 'logout',
      registration: 'register'
    },
    controllers: {
      sessions: 'api/v1/auth/sessions',
      registrations: 'api/v1/auth/registrations'
    }

  namespace :api do
    namespace :v1 do
      resources :clients
      resources :communications
    end
  end

  get "up" => "rails/health#show", as: :rails_health_check

  get '*path', to: 'frontend#index', constraints: ->(req) { !req.xhr? && req.format.html? }
  root 'frontend#index'
end