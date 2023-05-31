require "test_helper"

class EntitlementPeriodsTest < ActionDispatch::IntegrationTest
  setup do
    @entitlement_period = entitlement_periods(:one)
    @bob = users(:bob)
    @sarah = users(:sarah)
    Flipper.enable :holiday_functionality
  end

  test "should create entitlement_period" do
    sign_in @bob

    get entitlement_periods_path

    get new_entitlement_period_path

    assert_difference("EntitlementPeriod.count") do
      post entitlement_periods_path, params: { entitlement_period: { end_date: @entitlement_period.end_date + 1.year, start_date: @entitlement_period.start_date + 1.year } }
    end

    assert_redirected_to entitlement_periods_path
  end

  test "should not create entitlement_period" do
    sign_in @bob

    get new_entitlement_period_path

    assert_no_difference("EntitlementPeriod.count") do
      post entitlement_periods_path, params: { entitlement_period: { end_date: nil, start_date: nil } }
    end

    assert_template :new
  end

  test "should update entitlement_period" do
    sign_in @bob

    get entitlement_periods_path

    get edit_entitlement_period_path(@entitlement_period)

    patch entitlement_period_path(@entitlement_period), params: { entitlement_period: { end_date: @entitlement_period.end_date, start_date: @entitlement_period.start_date } }
    
    assert_redirected_to entitlement_periods_path
  end

end
