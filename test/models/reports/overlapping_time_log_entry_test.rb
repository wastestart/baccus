require "test_helper"

class OverlappingTimeLogEntryTest < ActiveSupport::TestCase
  setup do
    @this_month = Date.today.beginning_of_month
    @next_month = @this_month.next_month
    @employee_one = employees(:one)
    @employee_two = employees(:two)
    create_schedules_with_driver(@employee_one, @this_month, 2)
    create_schedules_with_driver(@employee_one, @next_month, 0)
    create_schedules_with_driver(@employee_one, @this_month, 0)
    create_schedules_with_driver(@employee_two, @this_month, 0)
    create_schedules_with_driver(@employee_two, @this_month, 0)
    create_schedules_with_driver(@employee_two, @next_month, 0)

    @bob = users(:bob)
    @sarah = users(:sarah)
    @sarah.update(restricted_locations: [@employee_one.location_id])
    Current.user = @bob
  end

  test "should be get data and filter by location - time logs overlapping" do
    params = {report_parameters: {location_id: @employee_one.location_id}, date: {year: @this_month.year, month: @this_month.month}}
    employee_time_logs = Reports::OverlappingTimeLogEntry.run(params)
    assert_equal 2, employee_time_logs.count

    params = {report_parameters: {location_id: @employee_two.location_id}, date: {year: @this_month.year, month: @this_month.month}}
    employee_time_logs = Reports::OverlappingTimeLogEntry.run(params)
    assert_equal 2, employee_time_logs.count

    create_schedules_with_driver(@employee_two, @this_month + 1.days, 0)
    create_schedules_with_driver(@employee_two, @this_month + 1.days, 0)
    employee_time_logs = Reports::OverlappingTimeLogEntry.run(params)
    assert_equal 4, employee_time_logs.count

    create_schedules_with_driver(@employee_two, @this_month + 2.days, 0)
    employee_time_logs = Reports::OverlappingTimeLogEntry.run(params)
    assert_equal 4, employee_time_logs.count

    time_logs = TimeLog.where(location_id: @employee_two.location_id, date: @this_month + 2.days)
    time_logs.each do |time_log|
      time_log.time_log_entries.each do |time_log_entry|
        time_log_entry.update!(start_time: "16:00", end_time: "18:00")
      end
    end
    create_schedules_with_driver(@employee_two, @this_month + 2.days, 0)
    employee_time_logs = Reports::OverlappingTimeLogEntry.run(params)
    assert_equal 4, employee_time_logs.count, "no change in count as additionl schedule times do not overlap with time logs"

    time_logs.each do |time_log|
      time_log.time_log_entries.each do |time_log_entry|
        time_log_entry.update!(start_time: "15:59", end_time: "18:00") if time_log_entry.start_time == "16:00"
      end
    end
    employee_time_logs = Reports::OverlappingTimeLogEntry.run(params)
    assert_equal 6, employee_time_logs.count, "time logs now overlap by 1 minute so should be reported"

    params = {report_parameters: {location_id: nil}, date: {year: @this_month.year, month: @this_month.month}}
    employee_time_logs = Reports::OverlappingTimeLogEntry.run(params)
    assert_equal 8, employee_time_logs.count, "all locations"

    Current.user = @sarah
    employee_time_logs = Reports::OverlappingTimeLogEntry.run(params)
    assert_equal 2, employee_time_logs.count, "restricted locations"
  end

  test "view is read only" do
    assert OverlappingTimeLogEntry.first.readonly?
  end
end
