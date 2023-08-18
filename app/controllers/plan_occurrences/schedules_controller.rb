class PlanOccurrences::SchedulesController < ApplicationController
  before_action :authenticate_user!

  # GET /schedules/new
  def new
  end

  # POST /schedules or /schedules.json
  def create
    @date = params[:date].to_date
    @open = params[:open] || "false"
    @location_id = params[:location_id]

    if @location_id.present?
      CreateSchedulesFromPlanOccurrencesJob.perform_now(@date, @location_id)
    elsif current_user.has_restricted_locations?
      Current.user.restricted_locations.compact.each do |location_id|
        CreateSchedulesFromPlanOccurrencesJob.perform_now(@date, location_id)
      end
    else
      CreateSchedulesFromPlanOccurrencesJob.perform_now(@date)
    end

    redirect_to schedules_path(params: {query: {date_eq: @date}}) if @open == "true"
    redirect_to plan_occurrences_path(params: {query: {date_eq: @date}}) if @open == "false"
  end
end
