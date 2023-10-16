require "test_helper"

class AbsenceTest < ActiveSupport::TestCase
  setup do
    @employee_one = employees(:one)
    @employee_two = employees(:two)

    @sick = duty_types(:two)
    @leave = duty_types(:three)

    @start_date = Date.new(2023, 5, 1)
    @end_date = @start_date + 6.days
    @sick_absence = PlannedAbsence.create!(employee_id: @employee_one.id, duty_type_id: @sick.id, start_date: @start_date, end_date: @start_date + 6.days)
    @leave_absence = PlannedAbsence.create!(employee_id: @employee_one.id, duty_type_id: @leave.id, start_date: @start_date + 7.days, end_date: @start_date + 13.days)

    @sick_absence_two = PlannedAbsence.create!(employee_id: @employee_two.id, duty_type_id: @sick.id, start_date: @start_date, end_date: @start_date + 6.days)
    Current.user = users(:bob)
    @sarah = users(:sarah)
    @sarah.update(restricted_locations: [@employee_one.location_id])

    @entitlement_period = entitlement_periods(:two) # 2023
    @employee_entitlement_period = EmployeeEntitlementPeriod.create!(employee_id: @employee_one.id, entitlement_period_id: @entitlement_period.id, contract_holiday_days: 25, carried_forward: 7, annual_holiday_entitlement: 32, used_days: 5)
  end

  test "absence reporting" do
    params = {report_parameters: {location_id: @employee_one.location_id, start_date: @start_date, end_date: @end_date}}
    report = Reports::Absence.run(params)
    assert_equal 1, report.length, "Should be 1 for this location, end date does not include the second one"

    @end_date = @start_date + 7.days
    params = {report_parameters: {location_id: @employee_one.location_id, start_date: @start_date, end_date: @end_date}}
    report = Reports::Absence.run(params)
    assert_equal 2, report.length, "Should be 1 for this location, end date now includes second one"
    report.each do |row|
      assert_equal 25, row.contract_holiday_days, "Should be 25"
      assert_equal 7, row.carried_forward, "Should be 7"
      assert_equal 32, row.annual_holiday_entitlement, "Should be 32"
      assert_equal 5, row.used_days, "Should be 5"
      assert_equal 27, row.remaining_days, "Should be 27"
      assert_equal @employee_one.name, row.name, "Should be employee one"
    end

    params = {report_parameters: {start_date: @start_date, end_date: @end_date}}
    report = Reports::Absence.run(params)
    assert_equal 3, report.length, "Should be 3 for all locations"

    params = {report_parameters: {start_date: @start_date + 8.days, end_date: @start_date + 18.days}}
    report = Reports::Absence.run(params)
    assert_equal 0, report.length, "Should be 0 for all locations, no absences start in the date range"

    params = {report_parameters: {start_date: @start_date - 18.days, end_date: @start_date - 1.days}}
    report = Reports::Absence.run(params)
    assert_equal 0, report.length, "Should be 0 for all locations, no absences start in the date range"

    Employee.update_all(active: false)
    params = {report_parameters: {start_date: @start_date, end_date: @end_date}}
    report = Reports::Absence.run(params)
    assert_equal 3, report.length, "Should be 3 for all locations, does not matter if employee now inactive"
    Employee.update_all(active: true)

    Employee.update_all(agency: true)
    report = Reports::Absence.run(params)
    assert_equal 0, report.length, "Should be 0 for all locations, does not include agency employees"

    params = {report_parameters: {start_date: @start_date, end_date: @end_date, include_agency: "true"}}
    report = Reports::Absence.run(params)
    assert_equal 3, report.length, "Should be 3 for all locations, agency filter is true"

    Current.user = @sarah

    Employee.update_all(agency: false)
    params = {report_parameters: {start_date: @start_date, end_date: @end_date}}
    report = Reports::Absence.run(params)
    assert_equal 2, report.length, "Should be 2 due to restricted locations"
  end
end
