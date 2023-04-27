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

    PlannedAbsence.create!(employee: @employee_one, start_date: @this_month + 2.day, end_date: @this_month + 5.day, duty_type: @sick)
    employee_time_logs = Reports::TimeLogAbsenceException.run(params)
    assert_equal 2, employee_time_logs.count, "Planned absence should be excluded"
    assert_equal 0, employee_time_logs.select{|time_log| time_log.other_absence_recorded == "Y"}.count, "Planned absence should not be flagged as other absence recorded"

    PlannedAbsence.create!(employee: @employee_one, start_date: @this_month, end_date: @this_month, duty_type: @leave)
    employee_time_logs = Reports::TimeLogAbsenceException.run(params)
    assert_equal 2, employee_time_logs.count, "Planned absence should be included"
    assert_equal 1, employee_time_logs.select{|time_log| time_log.other_absence_recorded == "Y"}.count, "Planned absence should be flagged as other absence recorded"

    params = {report_parameters: {location_id: @employee_two.location_id}, date: {year: @this_month.year, month: @this_month.month}}
    employee_time_logs = Reports::TimeLogAbsenceException.run(params)
    assert_equal 1, employee_time_logs.count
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
end