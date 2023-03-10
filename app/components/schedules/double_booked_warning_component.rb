# frozen_string_literal: true

class Schedules::DoubleBookedWarningComponent < ApplicationComponent
  attr_reader :double_booked_employees, :employee_id, :schedule

  def initialize(double_booked_employees:, employee_id:, schedule:)
    @double_booked_employees = double_booked_employees
    @employee_id = employee_id
    @schedule = schedule
  end

  def double_booked? 
    return false if double_booked_employees.nil?

    double_booked_employees.include?(employee_id)
  end
end
