class PlanOccurrences::SchedulesController < ApplicationController
  before_action :authenticate_user!

  # GET /schedules/new
  def new
  end

  # POST /schedules or /schedules.json
  def create
    @date = params[:date].to_date
    @open = params[:open] || "false"

    PlanOccurrence.where(date: @date, active: true).each do |plan_occurrence|
      next if plan_occurrence.schedule.present?

      @schedule = Schedule.create(
        name: plan_occurrence.display_name,
        plan_occurrence: plan_occurrence,
        vehicle: plan_occurrence.vehicle,
        driver: plan_occurrence.driver,
        helper_a: plan_occurrence.helper_a,
        helper_b: plan_occurrence.helper_b,
        helper_c: plan_occurrence.helper_c,
        date: plan_occurrence.date
      )
    end

    redirect_to schedules_path(params: { query: {date_eq: @date} }) if @open == "true"
    redirect_to plan_occurrences_path(params: { query: {date_eq: @date} }) if @open == "false"
  end
end
