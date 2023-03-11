require "test_helper"

class Schedules::EmployeeAllocationsControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  setup do
    @sarah = users(:sarah)
    @schedule = schedules(:one)
    @employee = employees(:one)
  end

  test "should get index" do
    sign_in @sarah
    get schedule_employee_allocations_path(schedule_id: @schedule.id, employee_id: @employee.id, turbo_frame: dom_id(@schedule, "tooltip_#{@employee.id}"))
    assert_response :success
  end

  test "should not get index" do
    get schedule_employee_allocations_path(schedule_id: @schedule.id, employee_id: @employee.id, turbo_frame: dom_id(@schedule, "tooltip_#{@employee.id}"))
    assert_redirected_to new_user_session_path
  end  
end
