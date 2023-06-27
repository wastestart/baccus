require "test_helper"

class EmployeeEntitlementPeriodsTest < ActionDispatch::IntegrationTest
  def setup
    @jessica = employees(:three) # no entitlement periods in the fixtures
    @sarah = users(:sarah)
    @entitlement_period_22 = entitlement_periods(:one)
    @entitlement_period_23 = entitlement_periods(:two)
    @extra_holiday_entitlement_reason_id = extra_holiday_entitlement_reasons(:one).id

    @jessica.update(contract_holiday_days: 22)
    @jessica.employee_extra_entitlements.create!(extra_holiday_entitlement_reason_id: @extra_holiday_entitlement_reason_id, days: 1)
    @jessica.employee_extra_entitlements.create!(extra_holiday_entitlement_reason_id: @extra_holiday_entitlement_reason_id, days: 0.5)
  end

  test "should create employee entitlement period" do
    sign_in @sarah

    get employee_path(@jessica, params: {tab: "holidays"})
    assert_response :success

    assert_difference("EmployeeEntitlementPeriod.count", 1) do
      assert_difference("EmployeeEntitlementPeriodExtra.count", 2) do
        post employee_employee_entitlement_periods_path(@jessica), params: {employee_entitlement_period: {entitlement_period_id: @entitlement_period_22.id}}
      end
    end

    assert_redirected_to employee_path(@jessica, params: {tab: "holidays"})
    employee_entitlement_period = EmployeeEntitlementPeriod.find_by(employee_id: @jessica.id, entitlement_period_id: @entitlement_period_22.id)
    assert_equal 22, employee_entitlement_period.contract_holiday_days
    assert_equal 23.5, employee_entitlement_period.annual_holiday_entitlement
    assert_equal 0, employee_entitlement_period.used_days
    assert_equal 23.5, employee_entitlement_period.remaining_days

    assert_difference("EmployeeEntitlementPeriod.count", 1) do
      assert_difference("EmployeeEntitlementPeriodExtra.count", 2) do
        post employee_employee_entitlement_periods_path(@jessica), params: {employee_entitlement_period: {entitlement_period_id: @entitlement_period_23.id}}
      end
    end

    employee_entitlement_period = EmployeeEntitlementPeriod.find_by(employee_id: @jessica.id, entitlement_period_id: @entitlement_period_23.id)
    assert_nil employee_entitlement_period.carried_forward, "carried forward is seperate task now"
    assert_equal 22, employee_entitlement_period.contract_holiday_days
    assert_equal 23.5, employee_entitlement_period.annual_holiday_entitlement
    assert_equal 0, employee_entitlement_period.used_days
    assert_equal 23.5, employee_entitlement_period.remaining_days
  end

  test "should update employee entitlement period" do
    sign_in @sarah

    get employee_path(@jessica, params: {tab: "holidays"})
    assert_response :success

    assert_difference("EmployeeEntitlementPeriod.count", 1) do
      assert_difference("EmployeeEntitlementPeriodExtra.count", 2) do
        post employee_employee_entitlement_periods_path(@jessica), params: {employee_entitlement_period: {entitlement_period_id: @entitlement_period_22.id}}
      end
    end

    employee_entitlement_period = EmployeeEntitlementPeriod.find_by(employee_id: @jessica.id, entitlement_period_id: @entitlement_period_22.id)

    patch employee_employee_entitlement_period_path(@jessica, employee_entitlement_period), params: {employee_entitlement_period: {contract_holiday_days: 23, carried_forward: -3}}
    assert_redirected_to employee_path(@jessica, params: {tab: "holidays"})

    employee_entitlement_period.reload
    assert_equal 23, employee_entitlement_period.contract_holiday_days
    assert_equal -3, employee_entitlement_period.carried_forward
    assert_equal 21.5, employee_entitlement_period.annual_holiday_entitlement, "contract=23, carried_forward=-3, extra=1.5"
    assert_equal 0, employee_entitlement_period.used_days
    assert_equal 21.5, employee_entitlement_period.remaining_days

    patch employee_employee_entitlement_period_path(@jessica, employee_entitlement_period), params: {employee_entitlement_period: {contract_holiday_days: 22, carried_forward: 0,
                                                                                                                                   employee_entitlement_period_extras_attributes: [{extra_holiday_entitlement_reason_id: @extra_holiday_entitlement_reason_id, days: 7}]}}

    employee_entitlement_period.reload
    assert_equal 22, employee_entitlement_period.contract_holiday_days
    assert_equal 0, employee_entitlement_period.carried_forward
    assert_equal 30.5, employee_entitlement_period.annual_holiday_entitlement, "contract=22, carried_forward=0, extra=8.5"
  end
end
