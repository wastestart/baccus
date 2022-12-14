require "test_helper"

class TimeLogEntriesControllerTest < ActionDispatch::IntegrationTest
 include Devise::Test::IntegrationHelpers

  setup do
    @time_log_entry = time_log_entries(:one)
    @sarah = users(:sarah)
  end

  test "should get index" do
    sign_in @sarah
    get time_log_entries_path
    assert_response :success
  end

  test "should not get index if not signed in" do
    get time_log_entries_path
    assert_redirected_to new_user_session_path
  end
end
