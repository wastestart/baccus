require "test_helper"

class BuildEntitlementPeriodCarryOverEmployeesTest < ActionDispatch::IntegrationTest
  setup do
    @bob = users(:bob)
    @entitlement_period21 = entitlement_periods(:three) # 2021 entitlement period
    @entitlement_period22 = entitlement_periods(:one) # 2022 entitlement period
    sign_in @bob
    Flipper.enable :holiday_functionality
    @employee_with_already_entitlement_period = employees(:trainee)
    @employee = employees(:one)
  end

  test "should not change anything as no pervious entitlement period" do
    get edit_build_entitlement_period_carry_over_employee_path(@entitlement_period21)
    assert_response :success

    perform_enqueued_jobs do
      patch build_entitlement_period_carry_over_employee_path(@entitlement_period21)
    end

    assert_redirected_to entitlement_periods_path

    @employee_with_already_entitlement_period.reload
    entitlement_period = @employee_with_already_entitlement_period.employee_entitlement_periods.find_by(entitlement_period_id: @entitlement_period21.id)
    assert_equal 5, entitlement_period.carried_forward
  end

  test "should get edit and build entitlement period employees and carry over" do
    get edit_build_entitlement_period_employee_path(@entitlement_period22)
    assert_response :success

    assert_difference("EmployeeEntitlementPeriod.count", 5) do
      perform_enqueued_jobs do
        patch build_entitlement_period_employee_path(@entitlement_period22)
      end
    end

    entitlement_period = EmployeeEntitlementPeriod.find_by(employee: @employee_with_already_entitlement_period, entitlement_period: @entitlement_period22)
    assert_nil entitlement_period.carried_forward

    entitlement_period = EmployeeEntitlementPeriod.find_by(employee: @employee, entitlement_period: @entitlement_period22)
    assert_equal 5, entitlement_period.carried_forward, "fom fixtures"

    get edit_build_entitlement_period_carry_over_employee_path(@entitlement_period22)
    assert_response :success

    perform_enqueued_jobs do
      patch build_entitlement_period_carry_over_employee_path(@entitlement_period22)
    end

    entitlement_period_previous = EmployeeEntitlementPeriod.find_by(employee: @employee_with_already_entitlement_period, entitlement_period: @entitlement_period21)
    entitlement_period = EmployeeEntitlementPeriod.find_by(employee: @employee_with_already_entitlement_period, entitlement_period: @entitlement_period22)
    assert_equal entitlement_period_previous.remaining_days, entitlement_period.carried_forward

    entitlement_period = EmployeeEntitlementPeriod.find_by(employee: @employee, entitlement_period: @entitlement_period22)
    assert_equal 5, entitlement_period.carried_forward, "from fixtures still as no previous entitlement period was created"
  end
end
