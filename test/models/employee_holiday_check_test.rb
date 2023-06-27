require "test_helper"

class EmployeeHolidayCheckTest < ActiveSupport::TestCase
  setup do
    @employee = employees(:trainee)
  end

  test "should return correct projected holiday entitlement" do
    start_date = "3 May 2021".to_date
    end_date = "7 May 2021".to_date

    holiday_entitlement_checks = EmployeeHolidayCheck.check(@employee, start_date, end_date, false, false)
    assert_equal 1, holiday_entitlement_checks.count
    assert_equal "01/01/2021 to 31/12/2021", holiday_entitlement_checks[0].period
    assert_equal 26, holiday_entitlement_checks[0].remaining_days
    assert_equal 5, holiday_entitlement_checks[0].proposed_used_days
    assert_equal 21, holiday_entitlement_checks[0].proposed_remaining_days

    holiday_entitlement_checks = EmployeeHolidayCheck.check(@employee, start_date, end_date, true, false)
    assert_equal 1, holiday_entitlement_checks.count
    assert_equal "01/01/2021 to 31/12/2021", holiday_entitlement_checks[0].period
    assert_equal 26, holiday_entitlement_checks[0].remaining_days
    assert_equal 4.5, holiday_entitlement_checks[0].proposed_used_days
    assert_equal 21.5, holiday_entitlement_checks[0].proposed_remaining_days

    holiday_entitlement_checks = EmployeeHolidayCheck.check(@employee, start_date, end_date, false, true)
    assert_equal 1, holiday_entitlement_checks.count
    assert_equal "01/01/2021 to 31/12/2021", holiday_entitlement_checks[0].period
    assert_equal 26, holiday_entitlement_checks[0].remaining_days
    assert_equal 4.5, holiday_entitlement_checks[0].proposed_used_days
    assert_equal 21.5, holiday_entitlement_checks[0].proposed_remaining_days

    holiday_entitlement_checks = EmployeeHolidayCheck.check(@employee, start_date, end_date, true, true)
    assert_equal 1, holiday_entitlement_checks.count
    assert_equal "01/01/2021 to 31/12/2021", holiday_entitlement_checks[0].period
    assert_equal 26, holiday_entitlement_checks[0].remaining_days
    assert_equal 4, holiday_entitlement_checks[0].proposed_used_days
    assert_equal 22, holiday_entitlement_checks[0].proposed_remaining_days

    start_date = "2 May 2021".to_date
    holiday_entitlement_checks = EmployeeHolidayCheck.check(@employee, start_date, end_date, false, false)
    assert_equal 1, holiday_entitlement_checks.count
    assert_equal "01/01/2021 to 31/12/2021", holiday_entitlement_checks[0].period
    assert_equal 26, holiday_entitlement_checks[0].remaining_days
    assert_equal 5, holiday_entitlement_checks[0].proposed_used_days
    assert_equal 21, holiday_entitlement_checks[0].proposed_remaining_days
  end
end
