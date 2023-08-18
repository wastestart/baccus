require "test_helper"

class TimeLogAbsenceExceptionTest < ActiveSupport::TestCase
  setup do
    @this_month = Date.today.beginning_of_month
    @next_month = @this_month.next_month
    @employee_one = employees(:one)
    @employee_two = employees(:two)
    @sick = duty_types(:two)
    @leave = duty_types(:three)
    create_schedules_with_driver(@employee_one, @this_month, 2)
    create_schedules_with_driver(@employee_one, @next_month, 0)
    create_schedules_with_driver(@employee_two, @this_month, 0)
    create_schedules_with_driver(@employee_two, @next_month, 0)

    update_time_logs_to_sick(@this_month)

    @bob = users(:bob)
    Current.user = @bob
    @sarah = users(:sarah)
    @sarah.update(restricted_locations: [@employee_two.location_id])
  end

  test "should be get data and filter by location - absent time logs excluded absences included" do
    params = {report_parameters: {location_id: @employee_one.location_id}, date: {year: @this_month.year, month: @this_month.month}}
    employee_time_logs = Reports::TimeLogAbsenceException.run(params)
    assert_equal 1, employee_time_logs.count

    update_time_logs_to_sick(@this_month + 1.day)
    employee_time_logs = Reports::TimeLogAbsenceException.run(params)
    assert_equal 2, employee_time_logs.count

    update_time_logs_to_sick(@this_month + 2.day)
    employee_time_logs = Reports::TimeLogAbsenceException.run(params)
    assert_equal 3, employee_time_logs.count
    assert_equal 3, employee_time_logs.count { |time_log| time_log.notes == "Hours recorded: if working change duty type to working on time log." }, "Time recorded on record should be reported"

    PlannedAbsence.create!(employee: @employee_one, start_date: @this_month + 2.day, end_date: @this_month + 5.day, duty_type: @sick)
    employee_time_logs = Reports::TimeLogAbsenceException.run(params)
    assert_equal 2, employee_time_logs.count, "Planned absence should be excluded"
    assert_equal 0, employee_time_logs.count { |time_log| time_log.other_absence_recorded == "Y" }, "Planned absence should not be flagged as other absence recorded"

    params = {report_parameters: {location_id: @employee_two.location_id}, date: {year: @this_month.year, month: @this_month.month}}
    employee_time_logs = Reports::TimeLogAbsenceException.run(params)
    assert_equal 1, employee_time_logs.count

    params = {report_parameters: {location_id: @employee_one.location_id}, date: {year: @this_month.year, month: @this_month.month}}
    PlannedAbsence.create!(employee: @employee_one, start_date: @this_month, end_date: @this_month, duty_type: @leave)
    update_time_logs_to_no_time(@this_month)
    update_time_logs_to_no_time(@this_month + 1.days)
    employee_time_logs = Reports::TimeLogAbsenceException.run(params)
    assert_equal 2, employee_time_logs.count, "Planned absence should be included"
    assert_equal 1, employee_time_logs.count { |time_log| time_log.other_absence_recorded == "Y" }, "Planned absence should be flagged as other absence recorded"
    assert_equal 1, employee_time_logs.count { |time_log| time_log.other_absence_type == "leave" }, "Planned absence of leave should show as other type of absence"
    assert_equal 1, employee_time_logs.count { |time_log| time_log.notes == "Other absence recorded: no action required if other absence type is accurate." }, "Planned absence should be flagged as other absence recorded in notes"
    assert_equal 1, employee_time_logs.count { |time_log| time_log.notes == "No absence recorded: please confirm employee was absent and record absence record for this date." }, "No time recorded and no absence should get No Absence note"

    params = {report_parameters: {}, date: {year: @this_month.year, month: @this_month.month}}
    employee_time_logs = Reports::TimeLogAbsenceException.run(params)
    assert_equal 3, employee_time_logs.count, "Planned absence should be included"
    assert_equal 1, employee_time_logs.count { |time_log| time_log.other_absence_recorded == "Y" }, "Planned absence should be flagged as other absence recorded"
    assert_equal 1, employee_time_logs.count { |time_log| time_log.other_absence_type == "leave" }, "Planned absence of leave should show as other type of absence"
    assert_equal 1, employee_time_logs.count { |time_log| time_log.notes == "Other absence recorded: no action required if other absence type is accurate." }, "Planned absence should be flagged as other absence recorded in notes"
    assert_equal 2, employee_time_logs.count { |time_log| time_log.notes == "No absence recorded: please confirm employee was absent and record absence record for this date." }, "No time recorded and no absence should get No Absence note"

    Current.user = @sarah
    employee_time_logs = Reports::TimeLogAbsenceException.run(params)
    assert_equal 1, employee_time_logs.count, "Planned absence should be included - restricted locations"
    assert_equal 0, employee_time_logs.count { |time_log| time_log.other_absence_recorded == "Y" }, "Planned absence should be flagged as other absence recorded - restricted locations"
    assert_equal 0, employee_time_logs.count { |time_log| time_log.other_absence_type == "leave" }, "Planned absence of leave should show as other type of absence - restricted locations"
    assert_equal 0, employee_time_logs.count { |time_log| time_log.notes == "Other absence recorded: no action required if other absence type is accurate." }, "Planned absence should be flagged as other absence recorded in notes - restricted locations"
    assert_equal 1, employee_time_logs.count { |time_log| time_log.notes == "No absence recorded: please confirm employee was absent and record absence record for this date." }, "No time recorded and no absence should get No Absence note - restricted locations"
  end

  test "should not count if the duty type is excluded from the report " do
    params = {report_parameters: {location_id: @employee_one.location_id}, date: {year: @this_month.year, month: @this_month.month}}
    employee_time_logs = Reports::TimeLogAbsenceException.run(params)
    assert_equal 1, employee_time_logs.count

    update_time_logs_to_sick(@this_month + 1.day)
    employee_time_logs = Reports::TimeLogAbsenceException.run(params)
    assert_equal 2, employee_time_logs.count

    @sick.update!(exclude_time_log_exception_report: true)

    employee_time_logs = Reports::TimeLogAbsenceException.run(params)
    assert_equal 0, employee_time_logs.count
  end

  private

  def update_time_logs_to_sick(date)
    time_logs = TimeLog.where(date: date)
    time_logs.each do |time_log|
      time_log.time_log_entries.each do |time_log_entry|
        time_log_entry.update!(duty_type_id: @sick.id)
      end
    end
  end

  def update_time_logs_to_no_time(date)
    time_logs = TimeLog.where(date: date)
    time_logs.each do |time_log|
      time_log.time_log_entries.each do |time_log_entry|
        time_log_entry.update!(start_time: nil, end_time: nil, hours_worked: nil)
      end
    end
  end
end
