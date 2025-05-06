class Car < ApplicationRecord
    has_many :bookings
    has_many :users, through: :bookings
  
    validates :name, :price, presence: true
  end
  