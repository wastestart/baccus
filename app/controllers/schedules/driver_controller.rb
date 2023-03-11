class Schedules::DriverController < ApplicationController
  include ScheduleConcern
  before_action :authenticate_user!
  
  def edit
    @schedule = Schedule.find(params[:schedule_id])
  end

  def update
    @schedule = Schedule.find(params[:schedule_id])
    old_driver_id = @schedule.driver_id
    respond_to do |format|
      if @schedule.update(schedule_params)
        format.turbo_stream do 
          @double_booked_employees = double_booked_employees_by_schedule(@schedule)
          broadcast_schedule_change(@schedule, [@schedule.driver_id, old_driver_id])
        end        
      else
        format.turbo_stream { render turbo_stream: turbo_stream.replace("#{helpers.dom_id(@schedule)}_driver_form", partial: "form", locals: { schedule: @schedule }) }
      end
    end
  end

  def show
    @schedule = Schedule.find(params[:schedule_id])
    @double_booked_employees = double_booked_employees_by_schedule(@schedule)
  end

  private

  def schedule_params
    params.require(:schedule).permit(:driver_id)
  end
end
