class PlannedAbsences::DaysController < ApplicationController
  before_action :authenticate_user!
  
  def index
    @date = params[:date].present? ? Date.parse(params[:date]) : Date.today
    location_id = params[:location_id]
    query = PlannedAbsence.eager_load(:employee, :duty_type).where("start_date <= ? AND end_date >= ?", @date, @date).where(active: true)
    query = query.where("employees.location_id = ?", location_id) if location_id.present?
    @planned_absences = query.order("employees.last_name ASC, employees.first_name ASC")
  end
end
