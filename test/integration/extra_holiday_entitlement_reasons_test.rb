require "test_helper"

class ExtraHolidayEntitlementReasonsTest < ActionDispatch::IntegrationTest

  setup do
    @extra_holiday_entitlement_reason = extra_holiday_entitlement_reasons(:one)
    @bob = users(:bob)
    @sarah = users(:sarah)
    Flipper.enable :holiday_functionality
  end

  test "should create extra_holiday_entitlement_reason" do
    sign_in @bob
    assert_difference("ExtraHolidayEntitlementReason.count") do
      post extra_holiday_entitlement_reasons_path, params: { extra_holiday_entitlement_reason: { active: @extra_holiday_entitlement_reason.active, default_days: @extra_holiday_entitlement_reason.default_days, description: "New Reason" } }
    end

    assert_redirected_to extra_holiday_entitlement_reasons_path
  end

  test "should not create extra_holiday_entitlement_reason" do
    sign_in @bob

    assert_no_difference("ExtraHolidayEntitlementReason.count") do
      post extra_holiday_entitlement_reasons_path, params: { extra_holiday_entitlement_reason: { active: @extra_holiday_entitlement_reason.active, default_days: @extra_holiday_entitlement_reason.default_days, description: nil } }
    end

    assert_template :new
  end 


  test "should update extra_holiday_entitlement_reason" do
    sign_in @bob
    old_active = @extra_holiday_entitlement_reason.active
    
    assert_no_difference("ExtraHolidayEntitlementReason.count") do
      patch extra_holiday_entitlement_reason_path(@extra_holiday_entitlement_reason), params: { extra_holiday_entitlement_reason: { active: !old_active, default_days: 33, description: "Mega Holiday Pack" } }
    end

    assert_redirected_to extra_holiday_entitlement_reasons_path

    @extra_holiday_entitlement_reason.reload
    assert_not_equal old_active, @extra_holiday_entitlement_reason.active
    assert_equal 33, @extra_holiday_entitlement_reason.default_days
    assert_equal "Mega Holiday Pack", @extra_holiday_entitlement_reason.description
  end

end
