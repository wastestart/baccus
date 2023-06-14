require "test_helper"

class HolidayRequests::DeclinesControllerTest < ActionDispatch::IntegrationTest
  setup do
    @user = users(:sarah)
    @holiday_request = holiday_requests(:two)
    Flipper.enable :holiday_functionality
  end

  test "should get edit" do
    sign_in @user
    get edit_holiday_requests_decline_path(@holiday_request)
    assert_response :success
  end
end
