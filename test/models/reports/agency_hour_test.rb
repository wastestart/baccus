require "test_helper"

class AgencyHourTest < ActiveSupport::TestCase
  setup do
    @this_month = Date.parse("1 May 2023") # a Monday
    @next_month = @this_month.next_month # a Thursday
    @employee_one = employees(:one)
    @employee_two = employees(:two)
    create_schedules_with_driver(@employee_one, @this_month, 2)
    create_schedules_with_driver(@employee_one, @next_month, 4)
    create_schedules_with_driver(@employee_two, @this_month, 4)
    create_schedules_with_driver(@employee_two, @next_month, 0)
    @employee_one.update!(agency: true)
    @employee_two.update!(agency: true)

    Current.user = users(:bob)
    @sarah = users(:sarah)
    @sarah.update(restricted_locations: [@employee_one.location_id])
  end

  test "should be get data with totals correct" do
    params = {report_parameters: {location_id: nil, start_date: @this_month, end_date: @this_month + 6.days}}
    agency_hours = Reports::AgencyHour.run(params)
    assert_equal 8, agency_hours.count

    agency_hour = agency_hours.find { |agency_hour| agency_hour.employee_id == @employee_one.id && agency_hour.date == @this_month.strftime("%d/%m/%Y") }
    assert_nil agency_hour.week_total
    assert_nil agency_hour.agreed_min_hours
    assert_equal 18, agency_hour.week_no
    assert_equal "MyString1", agency_hour.role

    agency_hour = agency_hours.find { |agency_hour| agency_hour.employee_id == @employee_one.id && agency_hour.date == (@this_month + 2.days).strftime("%d/%m/%Y") }
    assert_equal 24, agency_hour.week_total

    agency_hour = agency_hours.find { |agency_hour| agency_hour.employee_id == @employee_two.id && agency_hour.date == @this_month.strftime("%d/%m/%Y") }
    assert_nil agency_hour.week_total
    assert_nil agency_hour.agreed_min_hours

    agency_hour = agency_hours.find { |agency_hour| agency_hour.employee_id == @employee_two.id && agency_hour.date == (@this_month + 2.days).strftime("%d/%m/%Y") }
    assert_nil agency_hour.week_total

    agency_hour = agency_hours.find { |agency_hour| agency_hour.employee_id == @employee_two.id && agency_hour.date == (@this_month + 4.days).strftime("%d/%m/%Y") }
    assert_equal 40, agency_hour.week_total

    Current.user = @sarah
    params = {report_parameters: {location_id: nil, start_date: @this_month, end_date: @this_month + 6.days}}
    agency_hours = Reports::AgencyHour.run(params)
    assert_equal 3, agency_hours.count, "Should be 3 due to restricted locations employee 2 not included"
  end

  test "should be get data with applying min hours" do
    @employee_two.update!(default_hours: 10)
    params = {report_parameters: {location_id: nil, start_date: @this_month, end_date: @this_month + 6.days}}
    agency_hours = Reports::AgencyHour.run(params)
    assert_equal 8, agency_hours.count

    agency_hour = agency_hours.find { |agency_hour| agency_hour.employee_id == @employee_one.id && agency_hour.date == @this_month.strftime("%d/%m/%Y") }
    assert_nil agency_hour.week_total
    assert_nil agency_hour.agreed_min_hours

    agency_hour = agency_hours.find { |agency_hour| agency_hour.employee_id == @employee_one.id && agency_hour.date == (@this_month + 2.days).strftime("%d/%m/%Y") }
    assert_equal 24, agency_hour.week_total

    agency_hour = agency_hours.find { |agency_hour| agency_hour.employee_id == @employee_two.id && agency_hour.date == @this_month.strftime("%d/%m/%Y") }
    assert_nil agency_hour.week_total
    assert 10, agency_hour.agreed_min_hours
    assert 10, agency_hour.hours_worked

    agency_hour = agency_hours.find { |agency_hour| agency_hour.employee_id == @employee_two.id && agency_hour.date == (@this_month + 4.days).strftime("%d/%m/%Y") }
    assert_equal 50, agency_hour.week_total
  end

  test "view is read only" do
    assert AgencyEmplyoeeHour.first.readonly?
  end
end
