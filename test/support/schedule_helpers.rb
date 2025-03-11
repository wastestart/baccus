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

  def change_user_to_use_schedule_tabs(user)
    schedule_tab_1 = ScheduleTab.create(name: "Location 1, Type 1", location_ids: [locations(:one).id], route_type_ids: [route_types(:one).id])
    schedule_tab_2 = ScheduleTab.create(name: "Location 2, Type 2", location_ids: [locations(:two).id], route_type_ids: [route_types(:two).id])
    user_schedule_tab_1 = UserScheduleTab.create(user: user, schedule_tab: schedule_tab_1)
    user_schedule_tab_2 = UserScheduleTab.create(user: user, schedule_tab: schedule_tab_2)
    [user_schedule_tab_1, user_schedule_tab_2]
  end
end
