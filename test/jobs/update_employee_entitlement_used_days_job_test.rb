require "test_helper"

class UpdateEmployeeEntitlementUsedDaysJobTest < ActiveJob::TestCase
  
  test "job updates used days for all employee entitlements" do
    jessica = employees(:three) # no entitlement periods in the fixtures
    create_holiday_entitlements(jessica)
    sick = duty_types(:two)

    PlannedAbsence.create(employee: jessica, start_date: "29 Dec 2022".to_date, end_date: "6 Jan 2023".to_date, active: true, duty_type: sick)

    jessica.reload

    assert_equal 0, jessica.employee_entitlement_periods.first.used_days
    assert_equal 0, jessica.employee_entitlement_periods.second.used_days

    sick.update(holiday_entitlement: true)

    UpdateEmployeeEntitlementUsedDaysJob.perform_now

    jessica.reload

    assert_equal 2, jessica.employee_entitlement_periods.first.used_days
    assert_equal 5, jessica.employee_entitlement_periods.second.used_days
  end
end
