class PlanOccurrences::SchedulesController < ApplicationController
  include ScheduleConcern
  before_action :authenticate_user!

  # GET /schedules/new
  def new
  end

  # POST /schedules or /schedules.json
  def create
    @date = params[:date].to_date
    @open = params[:open] || "false"
    @location_ids = params[:location_id]
    @route_type_ids = params[:route_type_id]
    @location_ids = @location_ids.flatten.reject(&:empty?) if @location_ids.present? && @location_ids.is_a?(Array) && @location_ids.all? { |id| id.is_a?(String) }
    @route_type_ids = @route_type_ids.flatten.reject(&:empty?) if @route_type_ids.present? && @route_type_ids.is_a?(Array) && @route_type_ids.all? { |id| id.is_a?(String) }

    if @location_ids.present?
      CreateSchedulesFromPlanOccurrencesJob.perform_now(@date, @location_ids, @route_type_ids)
    elsif current_user.has_restricted_locations?
      Current.user.restricted_locations.compact.each do |location_id|
        CreateSchedulesFromPlanOccurrencesJob.perform_now(@date, location_id, @route_type_ids)
      end
    else
      CreateSchedulesFromPlanOccurrencesJob.perform_now(@date)
    end

    redirect_to with_tab_param(schedules_path(params: {query: {date_eq: @date}})) if @open == "true"
    redirect_to plan_occurrences_path(params: {query: {date_eq: @date}}) if @open == "false"
  end
end
