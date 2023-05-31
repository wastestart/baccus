require "test_helper"

class EntitlementPeriodsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @entitlement_period = entitlement_periods(:one)
    @bob = users(:bob)
    @sarah = users(:sarah)
    Flipper.enable :holiday_functionality
  end

  test "should get index" do
    sign_in @bob
    get entitlement_periods_path
    assert_response :success
  end

  test "should not get index" do
    get entitlement_periods_path
    assert_redirected_to new_user_session_path
  end

  test "should not get index not admin" do
    sign_in @sarah
    get entitlement_periods_path
    assert_redirected_to root_path
  end

  test "should get new" do
    sign_in @bob
    get new_entitlement_period_path
    assert_response :success
  end

  test "should not get new" do
    get new_entitlement_period_path
    assert_redirected_to new_user_session_path
  end

  test "should get edit" do
    sign_in @bob
    get edit_entitlement_period_path(@entitlement_period)
    assert_response :success
  end

  test "should not get edit" do
    get edit_entitlement_period_path(@entitlement_period)
    assert_redirected_to new_user_session_path
  end
end
