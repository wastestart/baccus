require "test_helper"

class HolidayRequestsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @sarah = users(:sarah)
    @holiday_request = holiday_requests(:one)
    Flipper.enable :holiday_functionality
  end

  test "should get index" do
    sign_in @sarah
    get holiday_requests_path
    assert_response :success
  end

  test "should not get index" do
    get holiday_requests_path
    assert_redirected_to new_user_session_path
  end

  test "should get new" do
    sign_in @sarah
    get new_holiday_request_path
    assert_response :success
  end

  test "should not get new" do
    get new_holiday_request_path
    assert_redirected_to new_user_session_path
  end

  test "should get edit" do
    sign_in @sarah
    get edit_holiday_request_path(@holiday_request)
    assert_response :success
  end

  test "should not get edit" do
    get edit_holiday_request_path(@holiday_request)
    assert_redirected_to new_user_session_path
  end

end
