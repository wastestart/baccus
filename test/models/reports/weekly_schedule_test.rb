require "test_helper"

class WeeklyScheduleTest < ActiveSupport::TestCase
  setup do
    @employee = employees(:one)
    create_schedules_with_driver(@employee, Time.zone.today, 1)
    @other_location = locations(:two)
    @bob = users(:bob)
    Current.user = @bob
    @sarah = users(:sarah)
    @sarah.update(restricted_locations: [@other_location.id])

    @route_type_one = route_types(:one)
    @route_type_two = route_types(:two)
  end

  test "should get data" do
    params = {report_parameters: {location_id: nil, date: Time.zone.today}}
    rows = Reports::WeeklySchedule.run(params)
    assert_equal 2, rows.count
    assert_not_equal "", rows[1].day_1, "Should return a value for day 1"

    Current.user = @sarah
    params = {report_parameters: {location_id: nil, date: Time.zone.today}}
    rows = Reports::WeeklySchedule.run(params)
    assert_equal 1, rows.count, "Retricted Locations prevent this returning any rows"

    Current.user = @bob
    params = {report_parameters: {location_id: @employee.location_id, date: Time.zone.today}}
    rows = Reports::WeeklySchedule.run(params)
    assert_equal 2, rows.count

    Current.user = @bob
    params = {report_parameters: {location_id: [@employee.location_id, @other_location.id], date: Time.zone.today}}
    rows = Reports::WeeklySchedule.run(params)
    assert_equal 2, rows.count

    Current.user = @bob
    params = {report_parameters: {location_id: nil, route_type_id: [@route_type_one.id, @route_type_two.id], date: Time.zone.today}}
    rows = Reports::WeeklySchedule.run(params)
    assert_equal 2, rows.count

    Current.user = @bob
    params = {report_parameters: {location_id: nil, route_type_id: [@route_type_two.id], date: Time.zone.today}}
    rows = Reports::WeeklySchedule.run(params)
    assert_equal 1, rows.count, "Should return the header row only"

    params = {report_parameters: {location_id: @other_location.id, date: Time.zone.today}}
    rows = Reports::WeeklySchedule.run(params)
    assert_equal 1, rows.count, "Should return the header row only"

    schedule = Schedule.where(driver_id: @employee.id, date: Time.zone.today).first
    schedule.time_log_entries.each do |time_log_entry|
      time_log_entry.update!(start_time: nil, end_time: nil)
    end
    schedule.update!(active: false)
    params = {report_parameters: {location_id: @employee.location_id, date: Time.zone.today}}
    rows = Reports::WeeklySchedule.run(params)
    assert_equal 2, rows.count
    assert_equal "", rows[1].day_1, "Should not  dreturn a value for day 1"
  end
end
