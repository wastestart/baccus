
# frozen_string_literal: true

module EmployeeConcern
  extend ActiveSupport::Concern

  included do
    before_action :set_employee
  end  

  private

  def set_employee
    @employee_id = params[:employee_id]
    @employee = Employee.find_by(id: @employee_id)
  end
end