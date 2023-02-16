class Employees::DetailsController < ApplicationController
  include EmployeeConcern
  before_action :authenticate_user!
  before_action :set_employee
  
  def index
    @templates = EmployeePlansSummary.where(employee_id: @employee.id).order("day_of_week desc")
  end
end
