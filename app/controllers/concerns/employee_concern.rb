
# frozen_string_literal: true

module EmployeeConcern
  extend ActiveSupport::Concern

  def set_employee
    @employee_id = params[:employee_id]
    @employee = Employee.find_by(id: @employee_id)
  end
end