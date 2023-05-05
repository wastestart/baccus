require "test_helper"

class EmployeePayrollSummaryTest < ActiveSupport::TestCase

  setup do 
    @this_month = "1 Mar 2023".to_date
    @next_month = @this_month.next_month
    @employee_one = employees(:one)
    @employee_two = employees(:two)
    Employee.create(last_name: "Carson", first_name: "Tervor", location_id: @employee_one.location_id, payroll_no: "123456", active: true)
    create_schedules_with_driver(@employee_one, @this_month, 4)
    create_schedules_with_driver(@employee_two, @this_month, 0)
  end

  test "should be get data and filter by location" do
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


  test "should get the data we expect" do
    @public_holiday = PublicHoliday.create!(description: "Test Holiday", date: @this_month)
    params = {report_parameters: {location_id: @employee_one.location_id, include_agency: "false"}, date: {year: @this_month.year, month: @this_month.month}} 
    employee_payroll_summary = Reports::EmployeePayrollSummary.run(params)
    employee_one_summary = employee_payroll_summary.select{|e| e.id == @employee_one.id}.first

    assert_equal 40, employee_one_summary.total_hours
    assert_equal 24, employee_one_summary.total_weekday_hours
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
  end

  test "inactive employee with activity in month should be included" do
    @employee_one.update(active: false)
    employee_five = employees(:five)
    employee_five.update(active: false)

    params =  {report_parameters: { include_agency: "false" }, date: {year: @this_month.year, month: @this_month.month}}
    employee_payroll_summary = Reports::EmployeePayrollSummary.run(params)
    employee_one_summary = employee_payroll_summary.select{|e| e.id == @employee_one.id}.first
    employee_five_summary = employee_payroll_summary.select{|e| e.id == employee_five.id}.first

    assert_equal 40, employee_one_summary.total_hours
    assert_equal @employee_one.name, employee_one_summary.name
    assert_nil employee_five_summary

    adjustment = Adjustment.create!(employee_id: employee_five.id, adjustment_reason_id: adjustment_reasons(:one).id,  date: @this_month, amount: 2, details: "Test Adjustment")
    employee_payroll_summary = Reports::EmployeePayrollSummary.run(params)
    employee_five_summary = employee_payroll_summary.select{|e| e.id == employee_five.id}.first
    assert_equal employee_five.name, employee_five_summary.name
    adjustment.destroy!

    employee_payroll_summary = Reports::EmployeePayrollSummary.run(params)
    employee_five_summary = employee_payroll_summary.select{|e| e.id == employee_five.id}.first
    assert_nil employee_five_summary

    PlannedAbsence.create(employee_id: employee_five.id, duty_type_id: duty_types(:one).id, start_date: @this_month, end_date: @this_month)
    employee_payroll_summary = Reports::EmployeePayrollSummary.run(params)
    employee_five_summary = employee_payroll_summary.select{|e| e.id == employee_five.id}.first
    assert_equal employee_five.name, employee_five_summary.name    
  end
end

