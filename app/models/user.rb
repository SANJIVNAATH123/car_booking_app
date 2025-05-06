class User < ApplicationRecord
    has_many :bookings
    has_many :cars, through: :bookings
  
    validates :name, presence: true
  end
  