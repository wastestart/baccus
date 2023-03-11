class Schedules::EmployeeAllocationsController < ApplicationController
  before_action :authenticate_user!

  def index
    @schedule = Schedule.find(params[:schedule_id])
    employee = Employee.find(params[:employee_id])
    employee_schedules = ScheduledEmployee.where(employee_id: employee.id, date: @schedule.date)
    @schedules = Schedule.where(id: employee_schedules.pluck(:id))
  end
end
