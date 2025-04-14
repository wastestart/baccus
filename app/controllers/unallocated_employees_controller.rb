class UnallocatedEmployeesController < ApplicationController
  include LocationParamsConcern
  include RouteTypeParamsConcern
  before_action :authenticate_user!

  def index
    @date = params[:date].to_date
    location_ids = extract_location_ids(params[:location_id])
    @route_type_ids = extract_route_type_ids(params[:route_type_ids])

    #  binding.remote_pry

    schedules = Schedule.where(date: @date, active: true)
    schedules = schedules.where(location_id: location_ids) if location_ids.present?
    used_employees = schedules.used_employees

    absent_employees = PlannedAbsence.where(active: true).where("start_date <= ? AND end_date >= ?", @date, @date).pluck(:employee_id)

    employees = Employee.includes(:employee_role)
    employees = employees.includes(:location) if @location_id.nil?
    employees = employees.where(active: true).where.not(id: used_employees + absent_employees)
    employees = employees.where(location_id: location_ids) if location_ids.present?
    employees = employees.where(location_id: current_user.restricted_locations) if current_user.has_restricted_locations?

    employees = employees.where("restricted_route_types = '{}' OR restricted_route_types && ARRAY[?]::integer[]", @route_type_ids) if @route_type_ids.present?
    @employees = employees
  end
end
