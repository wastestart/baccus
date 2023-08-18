require "test_helper"

class EmployeeTimeLogTest < ActiveSupport::TestCase
  setup do
    @this_month = Date.parse("1 May 2023") # a Monday
    @next_month = @this_month.next_month # a Thursday
    @employee_one = employees(:one)
    @employee_two = employees(:two)
    @sick = duty_types(:two)
    create_schedules_with_driver(@employee_one, @this_month, 2)
    create_schedules_with_driver(@employee_one, @next_month, 4)
    create_schedules_with_driver(@employee_two, @this_month, 0)
    create_schedules_with_driver(@employee_two, @next_month, 0)
    @bob = users(:bob)
    Current.user = @bob
    @sarah = users(:sarah)
    @sarah.update(restricted_locations: [@employee_one.location_id])
  end

  test "should be get data and filter by location" do
    run_standard_tests
  end

  test "should be get data and filter by location - employment end data after report period" do
    run_standard_tests(Time.zone.today + 365.days)
  end

  test "should respect the restricted_locations on user" do
    PlannedAbsence.create!(employee_id: @employee_two.id, start_date: @this_month + 3.days, end_date: @this_month + 8.days, duty_type_id: @sick.id) # this is 4th may to 9th may
    PlannedAbsence.create!(employee_id: @employee_one.id, start_date: @this_month + 3.days, end_date: @this_month + 3.days, duty_type_id: @sick.id)
    params = {report_parameters: {location_id: nil, include_agency: "false"}, date: {year: @this_month.year, month: @this_month.month}}
    employee_time_logs = Reports::EmployeeTimeLog.run(params)
    assert_equal 9, employee_time_logs.count

    Current.user = @sarah
    employee_time_logs = Reports::EmployeeTimeLog.run(params)
    assert_equal 4, employee_time_logs.count, "should not include employee_one - 3 days and 1 day absence"
  end

  test "should be get data and filter by location - absent time logs excluded absences included" do
    time_logs = TimeLog.where(date: @this_month)
    time_logs.each do |time_log|
      time_log.time_log_entries.each do |time_log_entry|
        time_log_entry.update!(duty_type_id: @sick.id)
      end
    end

    params = {report_parameters: {location_id: @employee_one.location_id, include_agency: "false"}, date: {year: @this_month.year, month: @this_month.month}}
    employee_time_logs = Reports::EmployeeTimeLog.run(params)
    assert_equal 2, employee_time_logs.count

    params = {report_parameters: {location_id: @employee_two.location_id, include_agency: "false"}, date: {year: @this_month.year, month: @this_month.month}}
    employee_time_logs = Reports::EmployeeTimeLog.run(params)
    assert_equal 0, employee_time_logs.count

    PlannedAbsence.create!(employee_id: @employee_one.id, start_date: @this_month - 3.days, end_date: @this_month, duty_type_id: @sick.id)
    PlannedAbsence.create!(employee_id: @employee_two.id, start_date: @this_month + 3.days, end_date: @this_month + 8.days, duty_type_id: @sick.id) # this is 4th may to 9th may

    params = {report_parameters: {location_id: @employee_one.location_id, include_agency: "false"}, date: {year: @this_month.year, month: @this_month.month}}
    employee_time_logs = Reports::EmployeeTimeLog.run(params)
    assert_equal 3, employee_time_logs.count

    params = {report_parameters: {location_id: nil, include_agency: "false"}, date: {year: @this_month.year, month: @this_month.month}}
    employee_time_logs = Reports::EmployeeTimeLog.run(params)
    assert_equal 7, employee_time_logs.count, "should not include sat + sun"

    @employee_two.update!(include_saturday_as_workday: true)
    employee_time_logs = Reports::EmployeeTimeLog.run(params)
    assert_equal 8, employee_time_logs.count, "should include sat"

    PlannedAbsence.create!(employee_id: @employee_one.id, start_date: @this_month + 3.days, end_date: @this_month + 3.days, duty_type_id: @sick.id)
    params = {report_parameters: {location_id: @employee_one.location_id, include_agency: "false"}, date: {year: @this_month.year, month: @this_month.month}}
    employee_time_logs = Reports::EmployeeTimeLog.run(params)
    assert_equal 4, employee_time_logs.count, "4 days Absence,Work,Work,Absence"
    @employee_one.update!(employment_end_date: @this_month + 1.days)
    employee_time_logs = Reports::EmployeeTimeLog.run(params)
    assert_equal 2, employee_time_logs.count, "2 days Absence,Work,Not Employeed,Not Employeed"
  end

  test "should only include agency if filter is on" do
    params = {report_parameters: {location_id: @employee_one.location_id, include_agency: "false"}, date: {year: @this_month.year, month: @this_month.month}}
    employee_time_logs = Reports::EmployeeTimeLog.run(params)
    assert_equal 3, employee_time_logs.count

    @employee_one.update!(agency: true)
    employee_time_logs = Reports::EmployeeTimeLog.run(params)
    assert_equal 0, employee_time_logs.count

    params = {report_parameters: {location_id: @employee_one.location_id, include_agency: "true"}, date: {year: @this_month.year, month: @this_month.month}}
    employee_time_logs = Reports::EmployeeTimeLog.run(params)
    assert_equal 3, employee_time_logs.count
  end

  test "should be get data we expect" do
    params = {report_parameters: {location_id: @employee_one.location_id, include_agency: "false"}, date: {year: @this_month.year, month: @this_month.month}}
    employee_time_logs = Reports::EmployeeTimeLog.run(params)
    employee_time_log = employee_time_logs.find { |employee_time_log| employee_time_log.employee_id == @employee_one.id && employee_time_log.date == @this_month.strftime("%d/%m/%Y") }
    assert_equal @employee_one.name, employee_time_log.name
    assert_equal @employee_one.location.name, employee_time_log.location
    assert_equal @employee_one.employee_role.description, employee_time_log.role
    assert_equal 8, employee_time_log.hours_worked
  end

  test "should be get data even if employee inactive" do
    @employee_one.update!(active: false)
    params = {report_parameters: {location_id: @employee_one.location_id, include_agency: "false"}, date: {year: @this_month.year, month: @this_month.month}}
    employee_time_logs = Reports::EmployeeTimeLog.run(params)
    assert_equal 3, employee_time_logs.count
  end

  test "should not include sunday unless there is time, saturday unless time or work on saturdays" do
    params = {report_parameters: {location_id: @employee_one.location_id, include_agency: "false"}, date: {year: @next_month.year, month: @next_month.month}}
    employee_time_logs = Reports::EmployeeTimeLog.run(params)
    assert_equal 5, employee_time_logs.count

    update_time_logs_to_no_time(@next_month)
    update_time_logs_to_no_time(@next_month + 1.day)
    update_time_logs_to_no_time(@next_month + 2.days)
    update_time_logs_to_no_time(@next_month + 3.days)
    update_time_logs_to_no_time(@next_month + 4.days)

    employee_time_logs = Reports::EmployeeTimeLog.run(params)
    assert_equal 3, employee_time_logs.count

    @employee_one.update!(include_saturday_as_workday: true)
    employee_time_logs = Reports::EmployeeTimeLog.run(params)
    assert_equal 4, employee_time_logs.count
  end

  private

  def update_time_logs_to_no_time(date)
    time_logs = TimeLog.where(date: date)
    time_logs.each do |time_log|
      time_log.time_log_entries.each do |time_log_entry|
        time_log_entry.update!(start_time: nil, end_time: nil, hours_worked: nil)
      end
    end
  end

  def run_standard_tests(employment_end_date = nil)
    @employee_one.update!(employment_end_date: employment_end_date) if employment_end_date.present?
    @employee_two.update!(employment_end_date: employment_end_date) if employment_end_date.present?
    params = {report_parameters: {location_id: @employee_one.location_id, include_agency: "false"}, date: {year: @this_month.year, month: @this_month.month}}
    employee_time_logs = Reports::EmployeeTimeLog.run(params)
    assert_equal 3, employee_time_logs.count

    params = {report_parameters: {location_id: @employee_two.location_id, include_agency: "false"}, date: {year: @this_month.year, month: @this_month.month}}
    employee_time_logs = Reports::EmployeeTimeLog.run(params)
    assert_equal 1, employee_time_logs.count

    params = {report_parameters: {location_id: nil, include_agency: "false"}, date: {year: @this_month.year, month: @this_month.month}}
    employee_time_logs = Reports::EmployeeTimeLog.run(params)
    assert_equal 4, employee_time_logs.count

    params = {report_parameters: {location_id: @employee_one.location_id, include_agency: "false"}, date: {year: @next_month.year, month: @next_month.month}}
    employee_time_logs = Reports::EmployeeTimeLog.run(params)
    assert_equal 5, employee_time_logs.count

    params = {report_parameters: {location_id: @employee_two.location_id, include_agency: "false"}, date: {year: @next_month.year, month: @next_month.month}}
    employee_time_logs = Reports::EmployeeTimeLog.run(params)
    assert_equal 1, employee_time_logs.count

    params = {report_parameters: {location_id: nil, include_agency: "false"}, date: {year: @next_month.year, month: @next_month.month}}
    employee_time_logs = Reports::EmployeeTimeLog.run(params)
    assert_equal 6, employee_time_logs.count
  end
end
