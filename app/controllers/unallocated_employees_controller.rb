class UnallocatedEmployeesController < ApplicationController
  before_action :authenticate_user!

  def index
    @date = params[:date].to_date
    @location_id = params[:location_id]

    schedules = Schedule.where(date: @date, active: true)
    schedules = schedules.where(location_id: @location_id) if @location_id.present?
    used_employees = schedules.used_employees

    absent_employees = PlannedAbsence.where(active: true).where("start_date <= ? AND end_date >= ?", @date, @date).pluck(:employee_id)

    employees = Employee.includes(:employee_role)
    employees = employees.includes(:location) if @location_id.nil?
    employees = employees.where(active: true).where.not(id: used_employees + absent_employees)
    employees = employees.where(location_id: @location_id) if @location_id.present?
    employees = employees.where(location_id: current_user.restricted_locations) if current_user.has_restricted_locations?
    @employees = employees
  end
end
