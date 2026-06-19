Rails.application.routes.draw do
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  # root "posts#index"

  # Note by Fauzan:
  # To write our first Hello World in rails, we need to write at minimum: a route, a controller with an action, and view to render.
  # "get" is the method we use for the "/items" path, and way route it to ItemsController in the index action

  # method -> path -> controller with action
  # get "/items", to: "items#index"
  # get "/items/new", to: "items#new"
  # post "/items", to: "items#create"
  # patch "/items/:id", to: "items#update"
  # put "/items/:id", to: "items#update"
  # delete "/items/:id", to: "items#destroy"

  # Rails make it simpler to write the above, so it will be way less redudancy
  resources :items
  # localhost:3000 will render the "/items" views
  root "items#index"
end
