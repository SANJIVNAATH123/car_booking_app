Rails.application.routes.draw do

  resources :users, only: [:create, :show, :destroy]
  resources :cars, only: [:index, :create, :destroy]
  resources :bookings, only: [:create, :destroy]


  get 'users/:id/bookings', to: 'users#past_bookings'
  get 'users/:id/booked_cars', to: 'users#booked_cars'
  get 'cars/:id/bookings', to: 'cars#past_bookings'
  
end
