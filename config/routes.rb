Rails.application.routes.draw do
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Defines the root path route ("/")
  # root "posts#index"
  get "/tasks", to: "tasks#index"
  get "/tasks/new", to: "tasks#new", as: "new_task"
  post "/tasks", to: "tasks#create"

  # VER MAIS INFO SOBRE UMA TAREFA (SHOW)
  # get "/tasks/1", to: "tasks#show"
  # params[:id] == 1
  get "/tasks/:id", to: "tasks#show", as: "task"

  # ATUALIZAR UMA TAREFA (EDIT/UPDATE)
  # 1. GET para ver o formulario
  # get "/tasks/2/edit"
  get "/tasks/:id/edit", to: "tasks#edit", as: "edit_task"
  # 2. PATCH para mandar os dados para o servidor
  patch "/tasks/:id", to: "tasks#update"

  # DELETAR UMA TAREFA (DESTROY)
  delete "/tasks/:id", to: "tasks#destroy"
end
