module ScheduleHelpers
  def create_schedules_with_driver(driver, date, add_days = 0)
    waste_type = waste_types(:one)
    route_type = route_types(:one)
    (0..add_days).each do |i|
      schedule = Schedule.create!(name: "Schedule (#{i} - #{driver.name})", date: date + i.days, location: driver.location, driver: driver, waste_type: waste_type, route_type: route_type)
      schedule.time_log_entries.each do |time_log_entry|
        time_log_entry.update!(start_time: "08:00", end_time: "16:00", employee_role_id: driver.employee_role_id)
      end
    end
  end
end
