Rails.application.routes.draw do
  namespace :api do
    namespace :v1 do
      resources :clothing, path: 'clothing', controller: 'clothing'
      get 'closet', to: 'closet#index'
    end
  end
end
