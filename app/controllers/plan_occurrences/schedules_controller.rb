# frozen_string_literal: true

# This is called when the user clicks Create Schedules for Date from schedules page
# Create schedules for a single date on plan occurrences page now uses the new batch schedule form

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
    @location_ids = location_ids_param
    @route_type_ids = route_type_ids_param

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
