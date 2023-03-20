require "test_helper"

class EmployeeTimeLogsSummaryTest < ActiveSupport::TestCase

  setup do 
    @this_month = Date.today.beginning_of_month
    @employee_one = employees(:one)
    create_schedules_with_driver(@employee_one, @this_month, 2)
    @employee_one.reload
  end

  test "should get employee one summary date for this month" do
    hours_summary = @employee_one.hours_summary(@this_month.year, @this_month.month)
    assert_equal 24, hours_summary.total_hours
  end
end
