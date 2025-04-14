require "test_helper"

class DailyScheduleTest < ActiveSupport::TestCase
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
    params = {report_parameters: {location_id: nil, start_date: Time.zone.today, end_date: Time.zone.today + 1.days}}
    rows, _footers = Reports::DailySchedule.run(params)
    assert_equal 2, rows.count

    Current.user = @sarah
    params = {report_parameters: {location_id: nil, start_date: Time.zone.today, end_date: Time.zone.today + 1.days}}
    rows, _footers = Reports::DailySchedule.run(params)
    assert_equal 0, rows.count, "Retricted Locations prevent this returning any rows"

    Current.user = @bob
    params = {report_parameters: {location_id: @employee.location_id, start_date: Time.zone.today, end_date: Time.zone.today + 1.days}}
    rows, _footers = Reports::DailySchedule.run(params)
    assert_equal 2, rows.count

    Current.user = @bob
    params = {report_parameters: {location_id: [@employee.location_id, @other_location.id], start_date: Time.zone.today, end_date: Time.zone.today + 1.days}}
    rows, _footers = Reports::DailySchedule.run(params)
    assert_equal 2, rows.count

    params = {report_parameters: {location_id: nil, route_type_id: [@route_type_one.id.to_s, @route_type_two.id.to_s], start_date: Time.zone.today, end_date: Time.zone.today + 1.days}}
    rows, _footers = Reports::DailySchedule.run(params)
    assert_equal 2, rows.count

    params = {report_parameters: {location_id: nil, route_type_id: [@route_type_two.id.to_s], start_date: Time.zone.today, end_date: Time.zone.today + 1.days}}
    rows, _footers = Reports::DailySchedule.run(params)
    assert_equal 0, rows.count

    Current.user = @bob
    params = {report_parameters: {location_id: [@employee.location_id, @other_location.id], route_type_id: [@route_type_one.id, @route_type_two.id], start_date: Time.zone.today, end_date: Time.zone.today + 1.days}}
    rows, _footers = Reports::DailySchedule.run(params)
    assert_equal 2, rows.count

    Current.user = @bob
    params = {report_parameters: {location_id: [@employee.location_id, @other_location.id], route_type_id: [@route_type_two.id], start_date: Time.zone.today, end_date: Time.zone.today + 1.days}}
    rows, _footers = Reports::DailySchedule.run(params)
    assert_equal 0, rows.count

    Current.user = @bob
    params = {report_parameters: {location_id: @employee.location_id, start_date: Time.zone.today, end_date: Time.zone.today + 1.days}}
    rows, _footers = Reports::DailySchedule.run(params)
    assert_equal 2, rows.count

    params = {report_parameters: {location_id: @other_location.id, start_date: Time.zone.today, end_date: Time.zone.today + 1.days}}
    rows, _footers = Reports::DailySchedule.run(params)
    assert_equal 0, rows.count, "Should not return schedules for other location - #{schedules.count} returned for location id: #{params[:report_parameters][:location_id]}, #{@employee.location_id}"

    schedule = Schedule.where(driver_id: @employee.id, date: Time.zone.today).first
    schedule.time_log_entries.each do |time_log_entry|
      time_log_entry.update!(start_time: nil, end_time: nil)
    end
    schedule.update!(active: false)
    params = {report_parameters: {location_id: @employee.location_id, start_date: Time.zone.today, end_date: Time.zone.today + 1.days}}
    rows, _footers = Reports::DailySchedule.run(params)
    assert_equal 1, rows.count
  end
end
