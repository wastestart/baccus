require "test_helper"

class BuildEntitlementPeriodEmployeesTest < ActionDispatch::IntegrationTest
  setup do
    @bob = users(:bob)
    @entitlement_period = entitlement_periods(:three) # "2021 entitlement period"
    sign_in @bob
    Flipper.enable :holiday_functionality
    @employee_agency = employees(:five)
    @employee_agency.update!(agency: true)
    @employee_deactive = employees(:four)
    @employee_deactive.update!(active: false)
    @employee_with_already_entitlement_period = employees(:trainee)
    @employee = employees(:one)
  end

  test "should get edit and build entitlement period employees" do
    get edit_build_entitlement_period_employee_path(@entitlement_period)
    assert_response :success

    assert_difference("EmployeeEntitlementPeriod.count", 3, "One employee has this and one employee is agency, and one is deactive ") do
      perform_enqueued_jobs do
        patch build_entitlement_period_employee_path(@entitlement_period)
      end
    end

    assert_redirected_to entitlement_periods_path

    @employee_agency.reload
    assert_equal 0, @employee_agency.employee_entitlement_periods.count
    @employee_deactive.reload
    assert_equal 0, @employee_deactive.employee_entitlement_periods.count
    @employee_with_already_entitlement_period.reload
    assert_equal 1, @employee_with_already_entitlement_period.employee_entitlement_periods.count
    @employee.reload
    assert_equal 2, @employee.employee_entitlement_periods.count
    employee_entitlement_period = EmployeeEntitlementPeriod.find_by(employee: @employee, entitlement_period: @entitlement_period)
    assert_equal 28.5, employee_entitlement_period.remaining_days
    assert_equal 28.5, employee_entitlement_period.annual_holiday_entitlement, "contract 25 and 3.5 extra"
  end
end
