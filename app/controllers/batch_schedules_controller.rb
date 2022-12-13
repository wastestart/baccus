class BatchSchedulesController < ApplicationController
  before_action :authenticate_user!

  def edit
    @date = params[:date].present? ? Date.parse(params[:date]) : Date.today
    @schedules = Schedule.includes(plan_occurrence: :plan).where(date: @date, active: true).order("plans.name asc")
  end
end