Rails.application.routes.draw do
  devise_for :users
  get  'users/complete_profile', to: 'users#complete_profile', as: :complete_profile
  patch 'users/complete_profile', to: 'users#update_profile'
  get 'tree/familia'
  get 'tree/persona'
  get 'tree/foto', to: 'tree#foto', as: :tree_foto
  get 'tree/fechas', to: 'tree#fechas', as: :tree_fechas
  get 'tree/personas_buscar', to: 'tree#personas_buscar', as: :tree_personas_buscar
  get 'tree/apellidos', to: 'tree#apellidos', as: :tree_apellidos
  get 'tree/ascendientes', to: 'tree#ascendientes', as: :tree_ascendientes
  get 'tree/parentesco', to: 'tree#parentesco', as: :tree_parentesco
  get 'tree/arbol', to: 'tree#arbol', as: :tree_arbol
  get 'tree/mis_fotos', to: 'tree#mis_fotos', as: :tree_mis_fotos
  get 'tree/print', to: 'tree#print', as: :tree_print
  resources :users, only: [:index, :edit, :update, :destroy]
  get 'tree/versiones', to: 'tree#versiones', as: :tree_versiones
  get 'tree/cumples'
  get 'tree/new'
  get 'tree/familia_json', to: 'tree#familia_json'
  resources :families_people
  resources :people_photos
  resources :photos
  resources :families
  resources :people
  root to: redirect('/tree/fechas')

  # cualquier ruta no reconocida (enlaces viejos, URLs escritas a mano...) lleva a la home en vez
  # de dar un 404; tiene que ir la última para no taparle el sitio a las rutas de verdad.
  # Se excluye "/rails/..." porque ahí es donde Active Storage (y cualquier otro engine interno de
  # Rails) monta sus propias rutas DESPUÉS de este fichero: sin la exclusión, este comodín se las
  # comía antes de que llegaran a su sitio y las fotos dejaban de verse.
  match "*unmatched", to: "application#route_not_found", via: :all,
        constraints: ->(req) { !req.path.start_with?("/rails/") }

  # For details on the DSL available within this file, see https://guides.rubyonrails.org/routing.html
end
