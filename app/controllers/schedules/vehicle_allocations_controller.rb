class Schedules::VehicleAllocationsController < ApplicationController
  before_action :authenticate_user!

  def index
    @schedule = Schedule.find(params[:schedule_id])
    @schedules = Schedule.where(vehicle_id: @schedule.vehicle_id, date: @schedule.date)
  end
end
