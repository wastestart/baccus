require "test_helper"

class EntitlementPeriodEmployeesControllerTest < ActionDispatch::IntegrationTest

  def setup
    @sarah = users(:sarah)
    Flipper.enable :holiday_functionality
  end

  test "should get index" do
    sign_in @sarah
    get entitlement_period_employees_path
    assert_response :success
  end

  test "should not get index - Flipper disabled" do
    Flipper.disable :holiday_functionality
    sign_in @sarah
    get entitlement_period_employees_path
    assert_redirected_to root_path
  end

  test "should redirect index when not logged in" do
    get entitlement_period_employees_path
    assert_redirected_to new_user_session_path
  end
end
