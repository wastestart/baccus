
# frozen_string_literal: true

module ScheduleConcern
  extend ActiveSupport::Concern

  def off_road_vehicles_by_date(date)
    schedule_maintenances = ScheduleMaintenance.where(date: date)
    off_road_vehicles = []
    schedule_maintenances.each do |schedule_maintenance|
      off_road_vehicles = off_road_vehicles + schedule_maintenance.off_road_vehicles
    end
    off_road_vehicles
  end

  def double_booked_employees_by_date(date)
    employees = ScheduledEmployee.select(:employee_id).where(date: date).group(:employee_id).having("count(*) > 1")
    employees.pluck(:employee_id)
  end

  def double_booked_employees_by_schedule(schedule)
    employees = ScheduledEmployee.select(:employee_id).where(date: schedule.date).where(employee_id: [schedule.driver_id, schedule.helper_a_id, schedule.helper_b_id, schedule.helper_c_id]).group(:employee_id).having("count(*) > 1")
    employees.pluck(:employee_id)
  end
end