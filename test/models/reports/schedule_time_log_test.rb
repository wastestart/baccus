require "test_helper"

class ScheduleTimeLogTest < ActiveSupport::TestCase
  setup do
    @employee_one = employees(:one)
    @employee_two = employees(:two)
    create_schedules_with_driver(@employee_one, Time.zone.today, 6)
    create_schedules_with_driver(@employee_two, Time.zone.today, 6)

    @bob = users(:bob)
    @sarah = users(:sarah)
    @sarah.update(restricted_locations: [@employee_two.location_id])
    Current.user = @bob

    # make schedule names the same to test weekly report
    Schedule.where(driver_id: @employee_one.id).each do |schedule|
      schedule.update(name: "Schedule (#{@employee_one.name})")
    end
    Schedule.where(driver_id: @employee_two.id).each do |schedule|
      schedule.update(name: "Schedule (#{@employee_two.name})")
    end
  end

  test "daily report" do
    params = {report_parameters: {location_id: nil, start_date: Time.zone.today, end_date: Time.zone.today + 2.days}}
    rows = Reports::ScheduleTimeLog.run_daily(params)
    assert_equal 6, rows.count

    params = {report_parameters: {location_id: @employee_one.location_id, start_date: Time.zone.today, end_date: Time.zone.today + 2.days}}
    rows = Reports::ScheduleTimeLog.run_daily(params)
    assert_equal 3, rows.count
    assert_equal @employee_one.name, rows[0].driver_name
    assert_equal 1, rows[0].total_time_logs
    assert_equal 1, rows[0].total_completed_time_logs
    assert_equal 8, rows[0].driver_hours
    assert_equal 8, rows[0].total_hours
    assert_equal Time.zone.today.strftime("%d/%m/%Y"), rows[0].from_date

    Current.user = @sarah
    params = {report_parameters: {location_id: nil, start_date: Time.zone.today, end_date: Time.zone.today + 2.days}}
    rows = Reports::ScheduleTimeLog.run_daily(params)
    assert_equal 3, rows.count
    assert_equal @employee_two.name, rows[0].driver_name
    assert_equal 1, rows[0].total_time_logs
    assert_equal 1, rows[0].total_completed_time_logs
    assert_equal 8, rows[0].driver_hours
    assert_equal 8, rows[0].total_hours
    assert_equal Time.zone.today.strftime("%d/%m/%Y"), rows[0].from_date
    assert_nil rows[0].to_date
  end

  test "weekly report" do
    params = {report_parameters: {location_id: nil, start_date: Time.zone.today, end_date: Time.zone.today + 6.days}}
    rows = Reports::ScheduleTimeLog.run_weekly(params)
    assert_equal 2, rows.count

    params = {report_parameters: {location_id: @employee_one.location_id, start_date: Time.zone.today, end_date: Time.zone.today + 6.days}}
    rows = Reports::ScheduleTimeLog.run_weekly(params)
    assert_equal 1, rows.count
    assert_equal "Schedule (#{@employee_one.name})", rows[0].name
    assert_equal Time.zone.today.strftime("%d/%m/%Y"), rows[0].from_date
    assert_equal (Time.zone.today + 6.days).strftime("%d/%m/%Y"), rows[0].to_date
    assert_equal 7, rows[0].total_schedules
    assert_equal 7, rows[0].total_time_logs
    assert_equal 7, rows[0].total_completed_time_logs
    assert_equal 56, rows[0].driver_hours
    assert_equal 56, rows[0].total_hours

    Current.user = @sarah
    params = {report_parameters: {location_id: nil, start_date: Time.zone.today, end_date: Time.zone.today + 5.days}}
    rows = Reports::ScheduleTimeLog.run_weekly(params)
    assert_equal 1, rows.count
    assert_equal "Schedule (#{@employee_two.name})", rows[0].name
    assert_equal Time.zone.today.strftime("%d/%m/%Y"), rows[0].from_date
    assert_equal (Time.zone.today + 5.days).strftime("%d/%m/%Y"), rows[0].to_date
    assert_equal 6, rows[0].total_schedules
    assert_equal 6, rows[0].total_time_logs
    assert_equal 6, rows[0].total_completed_time_logs
    assert_equal 48, rows[0].driver_hours
    assert_equal 48, rows[0].total_hours
  end
end
