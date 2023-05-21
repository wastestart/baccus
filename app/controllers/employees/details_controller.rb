class Employees::DetailsController < ApplicationController
  include EmployeeConcern
  before_action :authenticate_user!
  
  def index
    @templates = EmployeePlansSummary.where(employee_id: @employee.id).order("day_of_week asc")
  end
end
