require "test_helper"

class Employees::HolidayRequestsControllerTest < ActionDispatch::IntegrationTest
  def setup
    @employee = employees(:one)
    @sarah = users(:sarah)
  end

  test "should get index" do
    sign_in @sarah
    get employee_holiday_requests_path(@employee)
    assert_response :success
  end

  test "should not get index" do
    get employee_holiday_requests_path(@employee)
    assert_redirected_to new_user_session_path
  end

  test "should get new" do
    sign_in @sarah
    get new_employee_holiday_request_path(@employee)
    assert_response :success
  end

  test "should get edit" do    
    sign_in @sarah
    get edit_employee_holiday_request_path(@employee, holiday_requests(:one))
    assert_response :success
  end
end
