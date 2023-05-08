# frozen_string_literal: true

class Schedules::SpareEmployeeWarningComponent < ApplicationComponent
  attr_reader :employee_id, :schedule

  def initialize(employee_id:, schedule:)
    @employee_id = employee_id
    @schedule = schedule
  end

  def using_spare_employee?
    schedule.maintenance_spare_employees.include?(employee_id)
  end
end
