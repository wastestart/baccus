require "test_helper"

class EmployeeTimeLogsSummaryTest < ActiveSupport::TestCase

  setup do 
    @this_month = "1 Mar 2023".to_date
    @employee_one = employees(:one)
    create_schedules_with_driver(@employee_one, @this_month, 4)

    @public_holiday = PublicHoliday.create!(description: "Test Holiday", date: @this_month)
  end

  test "should count workday hours worday hours and bank holiday hours and workday hours include bank holiday hours" do 
    hours_summary = @employee_one.hours_summary(@this_month.year, @this_month.month)

    assert_equal 24, hours_summary[:total_weekday_hours]
    assert_equal 40, hours_summary[:total_hours]
    assert_equal 8, hours_summary[:total_public_holiday_hours]
    assert_equal 8, hours_summary[:total_saturday_hours]
    assert_equal 8, hours_summary[:total_sunday_hours]
  end  
end
