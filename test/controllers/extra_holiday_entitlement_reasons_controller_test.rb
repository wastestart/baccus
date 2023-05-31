require "test_helper"

class ExtraHolidayEntitlementReasonsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @extra_holiday_entitlement_reason = extra_holiday_entitlement_reasons(:one)
    @bob = users(:bob)
    @sarah = users(:sarah)
    Flipper.enable :holiday_functionality
  end

  test "should get index" do
    sign_in @bob
    get extra_holiday_entitlement_reasons_path
    assert_response :success
  end

  test "should not get index" do
    get extra_holiday_entitlement_reasons_path
    assert_redirected_to new_user_session_path
  end

  test "should not get index not admin" do
    sign_in @sarah
    get extra_holiday_entitlement_reasons_path
    assert_redirected_to root_path
  end

  test "should get new" do
    sign_in @bob
    get new_extra_holiday_entitlement_reason_path
    assert_response :success
  end

  test "should not get new" do
    get new_extra_holiday_entitlement_reason_path
    assert_redirected_to new_user_session_path
  end

  test "should get edit" do
    sign_in @bob
    get edit_extra_holiday_entitlement_reason_path(@extra_holiday_entitlement_reason)
    assert_response :success
  end

  test "should not get edit" do
    get edit_extra_holiday_entitlement_reason_path(@extra_holiday_entitlement_reason)
    assert_redirected_to new_user_session_path
  end
end
