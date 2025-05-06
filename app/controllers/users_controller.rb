class UsersController < ApplicationController
    def create
      user = User.new(user_params)
      if user.save
        render json: user
      else
        render json: user.errors, status: :unprocessable_entity
      end
    end
  
    def show
      user = User.find(params[:id])
      render json: user
    end
  
    def past_bookings
      user = User.find(params[:id])
      bookings = user.bookings.includes(:car)
      render json: bookings.as_json(include: :car)
    end
  
    def booked_cars
      user = User.find(params[:id])
      cars = user.cars.distinct
      render json: cars
    end

    def destroy
        user = User.find(params[:id])
        user.destroy
        render json: { message: "User deleted successfully" }
    end
      
  
    private
  
    def user_params
      params.require(:user).permit(:name)
    end
  end
  