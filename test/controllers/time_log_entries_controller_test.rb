require "test_helper"

class TimeLogEntriesControllerTest < ActionDispatch::IntegrationTest
 include Devise::Test::IntegrationHelpers

  setup do
    @time_log_entry = time_log_entries(:one)
    @sarah = users(:sarah)
    @schedule = schedules(:one)
    @employee = employees(:one)
    @time_log = time_logs(:one)
  end

  test "should get index" do
    sign_in @sarah
    get employee_time_log_entries_path(@employee)
    assert_response :success
  end

  test "should not get index if not signed in" do
    get employee_time_log_entries_path(@employee)
    assert_redirected_to new_user_session_path
  end

  test "should get new" do
    sign_in @sarah
    get new_time_log_time_log_entry_path(@time_log)
    assert_response :success
  end

  test "should get new from schedule" do
    sign_in @sarah
    get new_schedule_time_log_time_log_entry_path(@schedule, @time_log)
    assert_response :success
  end
end
