require "test_helper"

class PayrollDaysWorkedTest < ActiveSupport::TestCase

  setup do 
    @this_month = "1 Mar 2023".to_date
    @employee_one = employees(:one)
    create_schedules_with_driver(@employee_one, @this_month, 4)

    @public_holiday = PublicHoliday.create!(description: "Test Holiday", date: @this_month)
  end

  test "count payroll days in workday, saturday, sunday and public holiday category (public holidays included in workday count)" do
    payroll_days = Reports::PayrollDaysWorked.new(@this_month.year, @this_month.month)

    assert_equal 3, payroll_days.days_worked(@employee_one)
    assert_equal 1, payroll_days.days_worked_public_holiday(@employee_one)
    assert_equal 1, payroll_days.days_worked_saturday(@employee_one)
    assert_equal 1, payroll_days.days_worked_sunday(@employee_one)
  end
end