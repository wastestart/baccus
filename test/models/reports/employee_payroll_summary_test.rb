require "test_helper"

class EmployeePayrollSummaryTest < ActiveSupport::TestCase
  setup do
    @this_month = "1 Mar 2023".to_date
    @next_month = @this_month.next_month
    @employee_one = employees(:one)
    @employee_two = employees(:two)
    @employee_one.update(default_hours: 8.8)
    @employee_one.update(monthly_bonus: 123.44)
    Employee.create(last_name: "Hemming", first_name: "Zach", location_id: @employee_one.location_id, employee_role_id: @employee_one.employee_role_id, payroll_no: "123456", active: true, timesheet_required: true)
    # this employee is not timesheet required so should not be included in the report
    Employee.create(last_name: "Robinson", first_name: "Stephen", location_id: @employee_one.location_id, employee_role_id: @employee_one.employee_role_id, payroll_no: "654321", active: true, timesheet_required: false)
    create_schedules_with_driver(@employee_one, @this_month, 4)
    create_schedules_with_driver(@employee_two, @this_month, 0)

    Adjustment.create!(employee_id: @employee_one.id, adjustment_reason_id: adjustment_reasons(:one).id, date: @this_month, amount: 8)
    Adjustment.create!(employee_id: @employee_one.id, adjustment_reason_id: adjustment_reasons(:one).id, date: @this_month.end_of_month, amount: 8)

    @bob = users(:bob)
    Current.user = @bob
    @sarah = users(:sarah)
    @sarah.update!(restricted_locations: [@employee_one.location_id])
  end

  test "should be get data and filter by location" do
    run_standard_tests(nil)
  end

  test "should be get data and filter by location - employement data is in future" do
    # the employment end date is in future so doesn't affect this month's report
    run_standard_tests(Time.zone.today + 365.days)
  end

  test "should be handling the restricted locations on user" do
    params = {report_parameters: {location_id: nil, include_agency: "false"}, date: {year: @this_month.year, month: @this_month.month}}
    employee_payroll_summary = Reports::EmployeePayrollSummary.run(params)
    assert_equal 7, employee_payroll_summary.count

    Current.user = @sarah
    employee_payroll_summary = Reports::EmployeePayrollSummary.run(params)
    assert_equal 3, employee_payroll_summary.count

    params = {report_parameters: {location_id: @employee_two.location_id, include_agency: "false"}, date: {year: @this_month.year, month: @this_month.month}}
    employee_payroll_summary = Reports::EmployeePayrollSummary.run(params)
    assert_equal 0, employee_payroll_summary.count, "even if give a location that is not available is parameter should not return data"
  end

  test "should be get data and filter out if agency or not" do
    params = {report_parameters: {location_id: @employee_one.location_id, include_agency: "false"}, date: {year: @this_month.year, month: @this_month.month}}
    employee_payroll_summary = Reports::EmployeePayrollSummary.run(params)
    assert_equal 3, employee_payroll_summary.count

    @employee_one.update!(agency: true)
    employee_payroll_summary = Reports::EmployeePayrollSummary.run(params)
    assert_equal 2, employee_payroll_summary.count

    params = {report_parameters: {location_id: @employee_one.location_id, include_agency: "true"}, date: {year: @this_month.year, month: @this_month.month}}
    employee_payroll_summary = Reports::EmployeePayrollSummary.run(params)
    assert_equal 3, employee_payroll_summary.count
  end

  test "should get the data we expect - public holidays" do
    @public_holiday = PublicHoliday.create!(description: "Test Holiday", date: @this_month)
    params = {report_parameters: {location_id: @employee_one.location_id, include_agency: "false"}, date: {year: @this_month.year, month: @this_month.month}}
    employee_payroll_summary = Reports::EmployeePayrollSummary.run(params)
    employee_one_summary = employee_payroll_summary.find { |e| e.id == @employee_one.id }

    assert_equal 40, employee_one_summary.total_hours
    assert_equal 24, employee_one_summary.total_weekday_hours
    assert_equal 8.8, employee_one_summary.daily_contract_hours
    assert_equal 26.4, employee_one_summary.contract_hours_days_worked, "3 weekdays_recorded * 8.8"
    assert_equal(-2.4, employee_one_summary.overtime_hours, "total_weekeday_hours - contract_hours_days_worked")
    assert_equal 8, employee_one_summary.total_saturday_hours
    assert_equal 8, employee_one_summary.total_sunday_hours
    assert_equal 8, employee_one_summary.total_public_holiday_hours
    assert_equal 5, employee_one_summary.days_recorded
    assert_equal 3, employee_one_summary.weekdays_recorded
    assert_equal 1, employee_one_summary.saturday_days_recorded
    assert_equal 1, employee_one_summary.sunday_days_recorded
    assert_equal 1, employee_one_summary.public_holiday_days_recorded
    assert_equal @employee_one.name, employee_one_summary.name
    assert_equal @employee_one.payroll_no, employee_one_summary.payroll_no
    assert_equal @employee_one.location.name, employee_one_summary.location
    assert_equal @employee_one.employee_role.description, employee_one_summary.role
    assert_equal 2, employee_one_summary.number_of_adjustments
    assert_equal 16, employee_one_summary.total_adjustments, "monthly bonus should not be included"
    assert_equal 16 + 123.44, employee_one_summary.total_bonus, "monthly bonus should be included"
    assert_equal 5, employee_one_summary.subsistence_days_count

    # total_days_absent see PayrollPlannedAbsenceTest
  end

  test "inactive employee with activity in month should be included" do
    @employee_one.update(active: false)
    employee_five = employees(:five)
    employee_five.update(active: false)

    params = {report_parameters: {include_agency: "false"}, date: {year: @this_month.year, month: @this_month.month}}
    employee_payroll_summary = Reports::EmployeePayrollSummary.run(params)
    employee_one_summary = employee_payroll_summary.find { |e| e.id == @employee_one.id }
    employee_five_summary = employee_payroll_summary.find { |e| e.id == employee_five.id }

    assert_equal 40, employee_one_summary.total_hours
    assert_equal @employee_one.name, employee_one_summary.name
    assert_nil employee_five_summary

    adjustment = Adjustment.create!(employee_id: employee_five.id, adjustment_reason_id: adjustment_reasons(:one).id, date: @this_month, amount: 2, details: "Test Adjustment")
    employee_payroll_summary = Reports::EmployeePayrollSummary.run(params)
    employee_five_summary = employee_payroll_summary.find { |e| e.id == employee_five.id }
    assert_equal employee_five.name, employee_five_summary.name
    adjustment.destroy!

    employee_payroll_summary = Reports::EmployeePayrollSummary.run(params)
    employee_five_summary = employee_payroll_summary.find { |e| e.id == employee_five.id }
    assert_nil employee_five_summary

    PlannedAbsence.create(employee_id: employee_five.id, duty_type_id: duty_types(:one).id, start_date: @this_month, end_date: @this_month)
    employee_payroll_summary = Reports::EmployeePayrollSummary.run(params)
    employee_five_summary = employee_payroll_summary.find { |e| e.id == employee_five.id }
    assert_equal employee_five.name, employee_five_summary.name
  end

  test "should get data expect based on employment end date" do
    @public_holiday = PublicHoliday.create!(description: "Test Holiday", date: @this_month)
    @employee_one.update!(employment_end_date: @this_month + 1.days)
    params = {report_parameters: {location_id: @employee_one.location_id, include_agency: "false"}, date: {year: @this_month.year, month: @this_month.month}}
    employee_payroll_summary = Reports::EmployeePayrollSummary.run(params)
    assert_equal 3, employee_payroll_summary.count

    employee_one_summary = employee_payroll_summary.find { |e| e.id == @employee_one.id }

    assert_equal 16, employee_one_summary.total_hours, "employment ended on day 2 so even though 5 schedules only count hours from 2"
    assert_equal 16, employee_one_summary.total_weekday_hours
    assert_equal 8.8, employee_one_summary.daily_contract_hours
    assert_equal 17.6, employee_one_summary.contract_hours_days_worked, "2 weekdays_recorded * 8.8"
    assert_equal(-1.6, employee_one_summary.overtime_hours, "total_weekeday_hours - contract_hours_days_worked")
    assert_equal 0, employee_one_summary.total_saturday_hours
    assert_equal 0, employee_one_summary.total_sunday_hours
    assert_equal 8, employee_one_summary.total_public_holiday_hours, "day 1 was public holiday so 8 hours"
    assert_equal 2, employee_one_summary.days_recorded
    assert_equal 2, employee_one_summary.weekdays_recorded
    assert_equal 0, employee_one_summary.saturday_days_recorded
    assert_equal 0, employee_one_summary.sunday_days_recorded
    assert_equal 1, employee_one_summary.public_holiday_days_recorded
    assert_equal 1, employee_one_summary.number_of_adjustments
    assert_equal 8, employee_one_summary.total_adjustments
    assert_equal 8 + 123.44, employee_one_summary.total_bonus, "monthly bonus should be included"
    assert_equal 2, employee_one_summary.subsistence_days_count
  end

  private

  def run_standard_tests(employment_end_date = nil)
    @employee_one.update!(employment_end_date: employment_end_date)
    @employee_two.update!(employment_end_date: employment_end_date)

    params = {report_parameters: {location_id: @employee_one.location_id, include_agency: "false"}, date: {year: @this_month.year, month: @this_month.month}}
    employee_payroll_summary = Reports::EmployeePayrollSummary.run(params)
    assert_equal 3, employee_payroll_summary.count

    params = {report_parameters: {location_id: @employee_two.location_id, include_agency: "false"}, date: {year: @this_month.year, month: @this_month.month}}
    employee_payroll_summary = Reports::EmployeePayrollSummary.run(params)
    assert_equal 4, employee_payroll_summary.count

    params = {report_parameters: {location_id: nil, include_agency: "false"}, date: {year: @this_month.year, month: @this_month.month}}
    employee_payroll_summary = Reports::EmployeePayrollSummary.run(params)
    assert_equal 7, employee_payroll_summary.count

    params = {report_parameters: {location_id: @employee_one.location_id, include_agency: "false"}, date: {year: @next_month.year, month: @next_month.month}}
    employee_payroll_summary = Reports::EmployeePayrollSummary.run(params)
    assert_equal 3, employee_payroll_summary.count

    params = {report_parameters: {location_id: @employee_two.location_id, include_agency: "false"}, date: {year: @next_month.year, month: @next_month.month}}
    employee_payroll_summary = Reports::EmployeePayrollSummary.run(params)
    assert_equal 4, employee_payroll_summary.count

    params = {report_parameters: {location_id: nil, include_agency: "false"}, date: {year: @next_month.year, month: @next_month.month}}
    employee_payroll_summary = Reports::EmployeePayrollSummary.run(params)
    assert_equal 7, employee_payroll_summary.count
  end
end
