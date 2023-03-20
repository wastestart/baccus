require "test_helper"

class EmployeeTimeLogTest < ActiveSupport::TestCase

  setup do 
    @this_month = Date.today.beginning_of_month
    @next_month = @this_month.next_month
    @employee_one = employees(:one)
    @employee_two = employees(:two)
    create_schedules_with_driver(@employee_one, @this_month, 2)
    create_schedules_with_driver(@employee_one, @next_month, 0) 
    create_schedules_with_driver(@employee_two, @this_month, 0)
    create_schedules_with_driver(@employee_two, @next_month, 0)
  end

  test "should be get data and filter by location" do
    params = {report_parameters: {location_id: @employee_one.location_id}, date: {year: @this_month.year, month: @this_month.month}}
    employee_time_logs = Reports::EmployeeTimeLog.run(params)
    assert_equal 3, employee_time_logs.count

    params = {report_parameters: {location_id: @employee_two.location_id}, date: {year: @this_month.year, month: @this_month.month}}
    employee_time_logs = Reports::EmployeeTimeLog.run(params)
    assert_equal 1, employee_time_logs.count

    params = {report_parameters: {location_id: nil}, date: {year: @this_month.year, month: @this_month.month}}
    employee_time_logs = Reports::EmployeeTimeLog.run(params)
    assert_equal 4, employee_time_logs.count

    params = {report_parameters: {location_id: @employee_one.location_id}, date: {year: @next_month.year, month: @next_month.month}}
    employee_time_logs = Reports::EmployeeTimeLog.run(params)
    assert_equal 1, employee_time_logs.count

    params = {report_parameters: {location_id: @employee_two.location_id}, date: {year: @next_month.year, month: @next_month.month}}
    employee_time_logs = Reports::EmployeeTimeLog.run(params)
    assert_equal 1, employee_time_logs.count

    params = {date: {year: @next_month.year, month: @next_month.month}}
    employee_time_logs = Reports::EmployeeTimeLog.run(params)
    assert_equal 2, employee_time_logs.count
  end
end

