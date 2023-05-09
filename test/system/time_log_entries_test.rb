require "application_system_test_case"

class TimeLogEntriesTest < ApplicationSystemTestCase
  setup do
    @time_log_entry = time_log_entries(:one)
  end

  # test "visiting the index" do
  #   visit time_log_entries_url
  #   assert_selector "h1", text: "Time log entries"
  # end

  # test "should create time log entry" do
  #   visit time_log_entries_url
  #   click_on "New time log entry"

  #   fill_in "Duty type", with: @time_log_entry.duty_type_id
  #   fill_in "Employee", with: @time_log_entry.employee_id
  #   fill_in "Employee role", with: @time_log_entry.employee_role_id
  #   fill_in "End time", with: @time_log_entry.end_time
  #   fill_in "Hours worked", with: @time_log_entry.hours_worked
  #   fill_in "Schedule", with: @time_log_entry.schedule_id
  #   fill_in "Start time", with: @time_log_entry.start_time
  #   fill_in "Time log", with: @time_log_entry.time_log_id
  #   click_on "Create Time log entry"

  #   assert_text "Time log entry was successfully created"
  #   click_on "Back"
  # end

  # test "should update Time log entry" do
  #   visit time_log_entry_url(@time_log_entry)
  #   click_on "Edit this time log entry", match: :first

  #   fill_in "Duty type", with: @time_log_entry.duty_type_id
  #   fill_in "Employee", with: @time_log_entry.employee_id
  #   fill_in "Employee role", with: @time_log_entry.employee_role_id
  #   fill_in "End time", with: @time_log_entry.end_time
  #   fill_in "Hours worked", with: @time_log_entry.hours_worked
  #   fill_in "Schedule", with: @time_log_entry.schedule_id
  #   fill_in "Start time", with: @time_log_entry.start_time
  #   fill_in "Time log", with: @time_log_entry.time_log_id
  #   click_on "Update Time log entry"

  #   assert_text "Time log entry was successfully updated"
  #   click_on "Back"
  # end

  # test "should destroy Time log entry" do
  #   visit time_log_entry_url(@time_log_entry)
  #   click_on "Destroy this time log entry", match: :first

  #   assert_text "Time log entry was successfully destroyed"
  # end
end
