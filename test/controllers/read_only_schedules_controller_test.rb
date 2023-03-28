require "test_helper"

class ReadOnlySchedulesControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  setup do
    @time_log_entry = time_log_entries(:one)
    @sarah = users(:sarah)
    @sarah.update(read_only: true)
    @employee = employees(:one)
  end

  test "should be redirected to ReadOnlySchedulesController if read-only user" do
    sign_in @sarah
    get employee_time_log_entries_path(@employee)
    assert_redirected_to read_only_schedules_path

    get schedules_path
    assert_redirected_to read_only_schedules_path
  end
end
