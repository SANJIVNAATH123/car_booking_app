class CarsController < ApplicationController
    def index
      render json: Car.all
    end
  
    def create
      car = Car.new(car_params)
      if car.save
        render json: car, status: :created
      else
        render json: car.errors, status: :unprocessable_entity
      end
    end
  
    def past_bookings
      car = Car.find(params[:id])
      bookings = car.bookings.where('end_date < ?', Date.today)
      render json: bookings
    end

    def destroy
        car = Car.find(params[:id])
        car.destroy
        render json: { message: "Car deleted successfully" }
    end
      
  
    private
  
    def car_params
      params.require(:car).permit(:name, :price)
    end
  end
  