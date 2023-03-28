# frozen_string_literal: true

class Schedules::ReadOnlyEmployeeComponent < ApplicationComponent
  attr_reader :employee, :read_only_schedule

  def initialize(read_only_schedule, employee)
    @employee = employee
    @read_only_schedule = read_only_schedule
  end

  def employee_present? 
    @employee.present?
  end
end
