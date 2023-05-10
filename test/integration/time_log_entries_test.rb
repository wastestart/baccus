require "test_helper"

class TimeLogEntriesTest < ActionDispatch::IntegrationTest
  setup do
    @sarah = users(:sarah)
    @time_log = time_logs(:one)
    @schedule = schedules(:one)
    @employee_five = employees(:five) 
    create_schedules_with_driver(@employee_five, Time.zone.today, 0)
    @time_log_entry = TimeLog.where(date: Time.zone.today).first.time_log_entries.first
  end

  test "should create a new time log entry" do
    sign_in @sarah

    get new_time_log_time_log_entry_path(@time_log)
    assert :success

    assert_difference("TimeLogEntry.count") do
      post time_log_time_log_entries_path(@time_log), params: { time_log_entry: { schedule_id: @schedule.id, employee_id: @employee_five.id } }
    end
    assert_redirected_to edit_time_log_path(@time_log)
  end

  test "should create a new time log entry from schedule" do
    sign_in @sarah

    get new_schedule_time_log_time_log_entry_path(@schedule, @time_log)
    assert :success

    assert_difference("TimeLogEntry.count") do
      post schedule_time_log_time_log_entries_path(@schedule, @time_log), params: { time_log_entry: { schedule_id: @schedule.id, employee_id: @employee_five.id } }
    end
    assert_redirected_to edit_schedule_time_log_path(@schedule, @time_log)
  end

  test "should update a time log entry" do
    sign_in @sarah

    get edit_employee_time_log_entry_path(@employee_five, @time_log_entry)
    assert :success

    patch employee_time_log_entry_path(@employee_five, @time_log_entry), params: { time_log_entry: { start_time: "10:00", end_time: "16:00" } }
    employee_path(@employee_five, {tab: "times"})

    @time_log_entry.reload
    assert_equal 6, @time_log_entry.hours_worked
  end
end
