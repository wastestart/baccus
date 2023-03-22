require "test_helper"

class EmployeeTest < ActiveSupport::TestCase
  setup do 
    @employee = employees(:one)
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
end
