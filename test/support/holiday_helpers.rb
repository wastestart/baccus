module HolidayHelpers
  def create_holiday_entitlements(employee)
    entitlement_period_22 = entitlement_periods(:one)
    entitlement_period_23 = entitlement_periods(:two)
    extra_holiday_entitlement_reason_id = extra_holiday_entitlement_reasons(:one).id
    employee.update(contract_holiday_days: 22)
    employee.employee_extra_entitlements.create!(extra_holiday_entitlement_reason_id: extra_holiday_entitlement_reason_id, days: 1)
    employee.employee_extra_entitlements.create!(extra_holiday_entitlement_reason_id: extra_holiday_entitlement_reason_id, days: 0.5)
    employee.create_entitlement_period(entitlement_period_22.id)
    employee.create_entitlement_period(entitlement_period_23.id)
  end
end