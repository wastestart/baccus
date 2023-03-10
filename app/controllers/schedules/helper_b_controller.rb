class Schedules::HelperBController < ApplicationController
  include ScheduleConcern
  before_action :authenticate_user!
  before_action :set_schedule, only: [:edit, :update, :show]

  def edit
  end

  def update
    respond_to do |format|
      if @schedule.update(schedule_params)
        format.turbo_stream
      else
        format.turbo_stream { render turbo_stream: turbo_stream.replace("#{helpers.dom_id(@schedule)}_helper_b_form", partial: "form", locals: { schedule: @schedule }) }
      end
    end
  end

  def show
  end

  private 

  def set_schedule
    @schedule = Schedule.find(params[:schedule_id])
    @double_booked_employees = double_booked_employees_by_schedule(@schedule)
  end

  def schedule_params
    params.require(:schedule).permit(:helper_b_id)
  end
end
