class Adjustments::DaysController < ApplicationController
  include ScheduleConcern
  before_action :authenticate_user!

  def index
    @date = params[:date].present? ? Date.parse(params[:date]) : Date.today
    location_id = params[:location_id]
    query = Adjustment.eager_load(:employee, :adjustment_reason).where(date: @date)
    query = query.where("employees.location_id = ?", location_id) if location_id.present?
    query = query.where("employees.location_id IN (?)", current_user.restricted_locations) if current_user.has_restricted_locations?
    @adjustments = query.order("employees.last_name ASC, employees.first_name ASC")
  end
end
