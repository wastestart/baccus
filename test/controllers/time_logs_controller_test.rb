require "test_helper"

class TimeLogsControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  setup do
    @time_log = time_logs(:one)
    @sarah = users(:sarah)
  end

  test "should get index" do
    sign_in @sarah
    get time_logs_path
    assert_response :success
  end

  test "should show time_log" do
    sign_in @sarah
    get time_log_path(@time_log)
    assert_response :success
  end

  test "should get edit" do
    sign_in @sarah
    get edit_time_log_path(@time_log)
    assert_response :success
  end

  test "should update time_log" do
    sign_in @sarah
    patch time_log_path(@time_log), params: { time_log: { date: @time_log.date, notes: @time_log.notes } }
    assert_redirected_to time_logs_path
  end
end
