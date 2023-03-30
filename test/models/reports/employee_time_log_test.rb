require "test_helper"

class EmployeeTimeLogTest < ActiveSupport::TestCase

  setup do 
    @this_month = Date.today.beginning_of_month
    @next_month = @this_month.next_month
    @employee_one = employees(:one)
    @employee_two = employees(:two)
    @sick = duty_types(:two)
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

  test "should be get data and filter by location - absent time logs excluded absences included" do
    time_logs = TimeLog.where(date: @this_month)
    time_logs.each do |time_log|
      time_log.time_log_entries.each do |time_log_entry|
        time_log_entry.update!(duty_type_id: @sick.id)
      end
    end

    params = {report_parameters: {location_id: @employee_one.location_id}, date: {year: @this_month.year, month: @this_month.month}}
    employee_time_logs = Reports::EmployeeTimeLog.run(params)
    assert_equal 2, employee_time_logs.count

    params = {report_parameters: {location_id: @employee_two.location_id}, date: {year: @this_month.year, month: @this_month.month}}
    employee_time_logs = Reports::EmployeeTimeLog.run(params)
    assert_equal 0, employee_time_logs.count

    PlannedAbsence.create!(employee_id: @employee_one.id, start_date: @this_month - 3.days, end_date: @this_month, duty_type_id: @sick.id)
    PlannedAbsence.create!(employee_id: @employee_two.id, start_date: @this_month + 3.days, end_date: @this_month + 8.days, duty_type_id: @sick.id)

    params = {report_parameters: {location_id: @employee_one.location_id}, date: {year: @this_month.year, month: @this_month.month}}
    employee_time_logs = Reports::EmployeeTimeLog.run(params)
    assert_equal 3, employee_time_logs.count

    params = {report_parameters: {location_id: @employee_two.location_id}, date: {year: @this_month.year, month: @this_month.month}}
    employee_time_logs = Reports::EmployeeTimeLog.run(params)
    assert_equal 6, employee_time_logs.count
  end

  test "should be get data we expect" do
    params = {report_parameters: {location_id: @employee_one.location_id}, date: {year: @this_month.year, month: @this_month.month}}
    employee_time_logs = Reports::EmployeeTimeLog.run(params)
    
    employee_time_log = employee_time_logs.select {|employee_time_log| employee_time_log.employee_id == @employee_one.id && employee_time_log.date = @this_month}.first
    assert_equal @employee_one.name, employee_time_log.name
    assert_equal @employee_one.location.name, employee_time_log.location
    assert_equal @employee_one.employee_role.description, employee_time_log.role
    assert_equal 8, employee_time_log.hours_worked
  end

  test "should be get data even if employee inactive" do
    @employee_one.update!(active: false)
    params = {report_parameters: {location_id: @employee_one.location_id}, date: {year: @this_month.year, month: @this_month.month}}
    employee_time_logs = Reports::EmployeeTimeLog.run(params)
    assert_equal 3, employee_time_logs.count
  end
end

