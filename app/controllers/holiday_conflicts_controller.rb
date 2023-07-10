class HolidayConflictsController < ApplicationController
  before_action :authenticate_user!

  def index
    employee_id = params[:employee_id]
    start_date = params[:start].to_date
    end_date = params[:end].to_date
    start_half_day = params[:start_half_day]
    end_half_day = params[:end_half_day]
    employee = Employee.find(employee_id)
    warn_level = HolidayWarnLevel.find_by(location_id: employee.location_id, employee_role_id: employee.employee_role_id)

    if end_date < start_date
      holidays = []
    else
      holidays = Holiday.joins(:employee).active.where("employees.location_id = ? AND employees.employee_role_id = ? ", employee.location_id, employee.employee_role_id)
      holidays = holidays.where.not(employee_id: employee_id)
      holidays = holidays.where("start_date BETWEEN :start AND :end OR end_date BETWEEN :start AND :end OR (start_date < :start AND end_date > :end)", start: start_date, end: end_date).order(:start_date)
    end

    holiday_entitlement_checks = EmployeeHolidayCheck.check(employee, start_date, end_date, start_half_day, end_half_day)

    respond_to do |format|
      format.html { render partial: "conflict", locals: {holidays: holidays, warn_level: warn_level, holiday_entitlement_checks: holiday_entitlement_checks} }
    end
  end
end
