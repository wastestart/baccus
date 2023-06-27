require "test_helper"

class EntitlementPeriodTest < ActiveSupport::TestCase
  setup do
    @entitlement_period23 = entitlement_periods(:two) # 2023-01-01 to 2023-12-31
    @entitlement_period22 = entitlement_periods(:one) # 2022-01-01 to 2022-12-31
    @entitlement_period21 = entitlement_periods(:three) # 2021-01-01 to 2021-12-31
  end

  test "previous entitlement period" do
    assert_equal @entitlement_period22, @entitlement_period23.previous_entitlement_period
    assert_equal @entitlement_period21, @entitlement_period22.previous_entitlement_period
    assert_nil @entitlement_period21.previous_entitlement_period
  end

  test "prorate percentage" do
    assert_equal 100, @entitlement_period23.prorate_percentage(Date.new(2023, 1, 1))
    assert_equal 0, @entitlement_period23.prorate_percentage(Date.new(2023, 12, 31))
    assert_equal 50, @entitlement_period23.prorate_percentage(Date.new(2023, 6, 30))
    assert_equal 50, @entitlement_period23.prorate_percentage(Date.new(2023, 7, 1))
    assert_equal 83, @entitlement_period23.prorate_percentage(Date.new(2023, 3, 1))
    assert_equal 96, @entitlement_period23.prorate_percentage(Date.new(2023, 1, 15))
    assert_equal 4, @entitlement_period23.prorate_percentage(Date.new(2023, 12, 15))
  end
end
