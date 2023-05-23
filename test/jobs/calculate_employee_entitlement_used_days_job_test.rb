require "test_helper"

class CalculateEmployeeEntitlementUsedDaysJobTest < ActiveJob::TestCase

  test "job updates used days for employee entitlements" do
    jessica = employees(:three) # no entitlement periods in the fixtures
    create_holiday_entitlements(jessica)
    leave = duty_types(:three)

    PlannedAbsence.create(employee: jessica, start_date: "29 Dec 2022".to_date, end_date: "6 Jan 2023".to_date, active: true, duty_type: leave)

    CalculateEmployeeEntitlementUsedDaysJob.perform_now(jessica.id)
    jessica.reload

    assert_equal 2, jessica.employee_entitlement_periods.first.used_days
    assert_equal 5, jessica.employee_entitlement_periods.second.used_days
  end
end
