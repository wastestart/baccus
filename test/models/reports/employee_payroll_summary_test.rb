require "test_helper"

class EmployeePayrollSummaryTest < ActiveSupport::TestCase

  setup do 
    @this_month = Date.today.beginning_of_month
    @next_month = @this_month.next_month
    @employee_one = employees(:one)
    @employee_two = employees(:two)
    Employee.create(last_name: "Carson", first_name: "Tervor", location_id: @employee_one.location_id, payroll_no: "123456", active: true)
  end

  test "should be get data and filter by location" do
    params = {report_parameters: {location_id: @employee_one.location_id}, date: {year: @this_month.year, month: @this_month.month}} 
    employee_payroll_summary = Reports::EmployeePayrollSummary.run(params)
    assert_equal 3, employee_payroll_summary.count

    params = {report_parameters: {location_id: @employee_two.location_id}, date: {year: @this_month.year, month: @this_month.month}}
    employee_payroll_summary = Reports::EmployeePayrollSummary.run(params)
    assert_equal 4, employee_payroll_summary.count

    params = {report_parameters: {location_id: nil}, date: {year: @this_month.year, month: @this_month.month}}
    employee_payroll_summary = Reports::EmployeePayrollSummary.run(params)
    assert_equal 7, employee_payroll_summary.count

    params = {report_parameters: {location_id: @employee_one.location_id}, date: {year: @next_month.year, month: @next_month.month}}
    employee_payroll_summary = Reports::EmployeePayrollSummary.run(params)
    assert_equal 3, employee_payroll_summary.count

    params = {report_parameters: {location_id: @employee_two.location_id}, date: {year: @next_month.year, month: @next_month.month}}
    employee_payroll_summary = Reports::EmployeePayrollSummary.run(params)
    assert_equal 4, employee_payroll_summary.count

    params = {date: {year: @next_month.year, month: @next_month.month}}
    employee_payroll_summary = Reports::EmployeePayrollSummary.run(params)
    assert_equal 7, employee_payroll_summary.count
  end
end

