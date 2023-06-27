require "test_helper"

class BuildEntitlementPeriodCarryOverEmployeesControllerTest < ActionDispatch::IntegrationTest
  setup do
    @entitlement_period = entitlement_periods(:one)
    @bob = users(:bob)
    @sarah = users(:sarah)
    Flipper.enable :holiday_functionality
  end

  test "should get edit" do
    sign_in @bob
    get edit_build_entitlement_period_carry_over_employee_path(@entitlement_period)
    assert_response :success
  end

  test "should not get edit" do
    sign_in @sarah
    get edit_build_entitlement_period_carry_over_employee_path(@entitlement_period)
    assert_redirected_to root_path
  end
end
