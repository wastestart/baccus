require "test_helper"

class TimeLogsControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  setup do
    @time_log = time_logs(:one)
    @schedule = schedules(:one)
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
    time_log = assigns(:time_log)
    assert_equal 2, time_log.time_log_entries.length
    assert_response :success
    assert_select "form[action=?]", "/time_logs/#{@time_log.id}/edit"
    assert_select "a[href=?]", "/time_logs"
  end

  test "should get edit from schedule" do
    sign_in @sarah
    get edit_schedule_time_log_path(@schedule, @time_log)
    time_log = assigns(:time_log)
    assert_equal 1, time_log.time_log_entries.length    
    assert_response :success
    # no search on this form
    assert_select "form[action=?]", "/time_logs/#{@time_log.id}/edit", false
    assert_select "a[href=?]", "/schedules"
  end

  test "should update time_log" do
    sign_in @sarah
    patch time_log_path(@time_log), params: { time_log: { date: @time_log.date, notes: @time_log.notes } }
    assert_redirected_to time_logs_path
  end
end
