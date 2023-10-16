require "test_helper"

class UpcomingAbsenceTest < ActiveSupport::TestCase
  setup do
    @employee_one = employees(:one)
    @employee_two = employees(:two)

    @sick = duty_types(:two)
    @leave = duty_types(:three)

    @start_date = Date.new(2023, 5, 1)
    @sick_absence = PlannedAbsence.create!(employee_id: @employee_one.id, duty_type_id: @sick.id, start_date: @start_date, end_date: @start_date + 6.days)
    @leave_absence = PlannedAbsence.create!(employee_id: @employee_one.id, duty_type_id: @leave.id, start_date: @start_date + 7.days, end_date: @start_date + 13.days)

    @sick_absence_two = PlannedAbsence.create!(employee_id: @employee_two.id, duty_type_id: @sick.id, start_date: @start_date, end_date: @start_date + 6.days)
    Current.user = users(:bob)
    @sarah = users(:sarah)
    @sarah.update(restricted_locations: [@employee_one.location_id])
  end

  test "absence reporting" do
    params = {report_parameters: {location_id: @employee_one.location_id, date: @start_date}}
    report = Reports::UpcomingAbsence.run(params)
    assert_equal 2, report.length, "Should be 2 for this location"

    params = {report_parameters: {date: @start_date}}
    report = Reports::UpcomingAbsence.run(params)
    assert_equal 3, report.length, "Should be 3 for all locations"

    Current.user = @sarah

    params = {report_parameters: {date: @start_date}}
    report = Reports::UpcomingAbsence.run(params)
    assert_equal 2, report.length, "Should be 2 due to restricted locations"
  end
end
