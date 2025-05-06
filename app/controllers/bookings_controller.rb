class BookingsController < ApplicationController
    def create
      booking = Booking.new(booking_params)
      if booking.save
        render json: booking
      else
        render json: booking.errors, status: :unprocessable_entity
      end
    end

    def destroy
        booking = Booking.find(params[:id])
        booking.destroy
        render json: { message: "Booking deleted successfully" }
    end
      
  
    private
  
    def booking_params
      params.require(:booking).permit(:user_id, :car_id, :start_date, :end_date)
    end
  end
  