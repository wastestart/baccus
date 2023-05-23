require "test_helper"

class EmployeeEntitlementPeriodsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @employee_entitlement_period = employee_entitlement_periods(:one)
    @employee = employees(:one)
    @sarah = users(:sarah)
  end

  test "should get index" do
    sign_in @sarah
    get employee_employee_entitlement_periods_path(@employee)
    assert_response :success
  end

  test "should not get index if not logged in" do
    get employee_employee_entitlement_periods_path(@employee)
    assert_redirected_to new_user_session_path
  end

  test "should get edit" do
    sign_in @sarah
    get edit_employee_employee_entitlement_period_path(@employee, @employee_entitlement_period)
    assert_response :success
  end


  # test "should create employee_entitlement_period" do
  #   assert_difference("EmployeeEntitlementPeriod.count") do
  #     post employee_entitlement_periods_path, params: { employee_entitlement_period: { annual_holiday_entitlement: @employee_entitlement_period.annual_holiday_entitlement, carried_forward: @employee_entitlement_period.carried_forward, contract_holiday_days: @employee_entitlement_period.contract_holiday_days, employee_id: @employee_entitlement_period.employee_id, entitlement_period_id: @employee_entitlement_period.entitlement_period_id, used_days: @employee_entitlement_period.used_days } }
  #   end

  #   assert_redirected_to employee_entitlement_period_path(EmployeeEntitlementPeriod.last)
  # end

  # test "should update employee_entitlement_period" do
  #   patch employee_entitlement_period_path(@employee_entitlement_period), params: { employee_entitlement_period: { annual_holiday_entitlement: @employee_entitlement_period.annual_holiday_entitlement, carried_forward: @employee_entitlement_period.carried_forward, contract_holiday_days: @employee_entitlement_period.contract_holiday_days, employee_id: @employee_entitlement_period.employee_id, entitlement_period_id: @employee_entitlement_period.entitlement_period_id, used_days: @employee_entitlement_period.used_days } }
  #   assert_redirected_to employee_entitlement_period_path(@employee_entitlement_period)
  # end
end
