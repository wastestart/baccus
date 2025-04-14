class Adjustments::DaysController < ApplicationController
  include ScheduleConcern
  include LocationParamsConcern
  before_action :authenticate_user!

  def index
    @date = params[:date].present? ? Date.parse(params[:date]) : Date.today
    location_ids = extract_location_ids(params[:location_id])
    query = Adjustment.eager_load(:employee, :adjustment_reason).where(date: @date)
    query = query.where("employees.location_id IN (?)", location_ids) if location_ids.present?
    query = query.where("employees.location_id IN (?)", current_user.restricted_locations) if current_user.has_restricted_locations?
    @adjustments = query.order("employees.last_name ASC, employees.first_name ASC")
  end
end
