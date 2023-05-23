require "test_helper"

class ContractHolidaysTest < ActionDispatch::IntegrationTest

  setup do
    @employee = employees(:one)
    @employee_extra_day = employee_extra_entitlements(:one)
    @bob = users(:bob)
    @sarah = users(:sarah)
  end

  test "should update contract days and extra days and maintain entitlement days" do
    sign_in @sarah

    get edit_employee_entitlement_path(@employee)
    assert_response :success

    patch employee_entitlement_path(@employee), params: { employee: { contract_holiday_days: 25 } }
    assert_redirected_to employee_path(@employee, params: {tab: "holidays"})
    @employee.reload
    assert_equal 28.5, @employee.annual_holiday_entitlement, "Annual holiday entitlement should be 28 days after update 25 + 3.5"

    assert_difference('EmployeeExtraEntitlement.count', -1) do
      patch employee_entitlement_path(@employee), params: { employee: { contract_holiday_days: 25, employee_extra_entitlements_attributes: [{id: @employee_extra_day.id, extra_holiday_entitlement_reason_id: @employee_extra_day.extra_holiday_entitlement_reason_id, days: @employee_extra_day.days, notes: @employee_extra_day.notes, _destroy: 1 }] } }
    end
    assert_redirected_to employee_path(@employee, params: {tab: "holidays"})
    @employee.reload
    assert_equal 25, @employee.annual_holiday_entitlement, "Annual holiday entitlement should be 25 days after update"

    assert_difference('EmployeeExtraEntitlement.count', 1) do
      patch employee_entitlement_path(@employee), params: { employee: { contract_holiday_days: 20, employee_extra_entitlements_attributes: [{extra_holiday_entitlement_reason_id: @employee_extra_day.extra_holiday_entitlement_reason_id, days: 4.5, notes: @employee_extra_day.notes }] } }
    end
    assert_redirected_to employee_path(@employee, params: {tab: "holidays"})
    @employee.reload
    assert_equal 24.5, @employee.annual_holiday_entitlement, "Annual holiday entitlement should be 29.5 days after update 20 + 4.5"
  end
end
