require "test_helper"

class EmployeeTest < ActiveSupport::TestCase
  setup do
    @employee = employees(:one)
    @entitlement_period = entitlement_periods(:three) # "2021 entitlement period"
  end

  test "workdays in week" do
    @employee.update(include_saturday_as_workday: false)
    assert_equal 5, @employee.workdays_in_week
    @employee.update(include_saturday_as_workday: true)
    assert_equal 6, @employee.workdays_in_week
  end

  test "work days in month" do
    year = 2023
    month = 3
    @employee.update(include_saturday_as_workday: false)
    assert_equal 23, @employee.working_days_in_month(year, month)
    @employee.update(include_saturday_as_workday: true)
    assert_equal 27, @employee.working_days_in_month(year, month)
  end

  test "create entitlement period" do
    @employee.create_entitlement_period(@entitlement_period.id)
    employee_entitlement_period = EmployeeEntitlementPeriod.find_by(employee: @employee, entitlement_period: @entitlement_period)
    assert_equal 28.5, employee_entitlement_period.remaining_days
    assert_equal 28.5, employee_entitlement_period.annual_holiday_entitlement, "contract 25 and 3.5 extra"
  end

  test "create entitlement period with prorate days as start date" do
    @employee.update(employment_start_date: Date.new(2021, 1, 31))
    @employee.create_entitlement_period(@entitlement_period.id)
    employee_entitlement_period = EmployeeEntitlementPeriod.find_by(employee: @employee, entitlement_period: @entitlement_period)
    assert_equal 26.5, employee_entitlement_period.remaining_days
    assert_equal 26.5, employee_entitlement_period.annual_holiday_entitlement, "contract 25, prorate % 91 = 23 + 3.5 extra"
    employee_entitlement_period.destroy

    @employee.update(employment_start_date: Date.new(2021, 6, 30))
    @employee.create_entitlement_period(@entitlement_period.id)
    employee_entitlement_period = EmployeeEntitlementPeriod.find_by(employee: @employee, entitlement_period: @entitlement_period)
    assert_equal 16, employee_entitlement_period.remaining_days
    assert_equal 16, employee_entitlement_period.annual_holiday_entitlement, "contract 25, prorate % 50 = 12.5 + 3.5 extra"
    employee_entitlement_period.destroy

    @employee.update(employment_start_date: Date.new(2021, 12, 15))
    @employee.create_entitlement_period(@entitlement_period.id)
    employee_entitlement_period = EmployeeEntitlementPeriod.find_by(employee: @employee, entitlement_period: @entitlement_period)
    assert_equal 4.5, employee_entitlement_period.remaining_days
    assert_equal 4.5, employee_entitlement_period.annual_holiday_entitlement, "contract 25, prorate % 4 = 1 + 3.5 extra"
    employee_entitlement_period.destroy
  end

  test "dont create entitlement period if start date past end date of entitlement" do
    @employee.update(employment_start_date: Date.new(2022, 1, 31))
    @employee.create_entitlement_period(@entitlement_period.id)
    employee_entitlement_period = EmployeeEntitlementPeriod.find_by(employee: @employee, entitlement_period: @entitlement_period)
    assert_nil employee_entitlement_period

    @employee.update(employment_start_date: Date.new(2021, 12, 31))
    @employee.create_entitlement_period(@entitlement_period.id)
    employee_entitlement_period = EmployeeEntitlementPeriod.find_by(employee: @employee, entitlement_period: @entitlement_period)
    assert_equal 3.5, employee_entitlement_period.annual_holiday_entitlement, "contract 25, prorate % 0 = 0 + 3.5 extra"
  end

  test "compact_restricted_route_types" do
    @employee.update(restricted_route_types: [1, 2, 2, 3])
    assert_equal [1, 2, 3], @employee.restricted_route_types

    @employee.update(restricted_route_types: [nil])
    assert_equal [], @employee.restricted_route_types

    @employee.update(restricted_route_types: [1, nil, 2, nil, 3])
    assert_equal [1, 2, 3], @employee.restricted_route_types
  end
end
