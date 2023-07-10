require "test_helper"

# Testing Holiday.used_days_between
class HolidayTest < ActiveSupport::TestCase
  def setup
    @jessica = employees(:three) # no entitlement periods in the fixtures
    create_holiday_entitlements(@jessica)
    @jessica.update(include_saturday_as_workday: false)
    @leave = duty_types(:three)
    @sick = duty_types(:two)
    @entitlement_period_22 = entitlement_periods(:one)
    @entitlement_period_23 = entitlement_periods(:two)
  end

  test "holiday check the counts" do
    absence = PlannedAbsence.create(employee: @jessica, start_date: "29 Dec 2022".to_date, end_date: "6 Jan 2023".to_date, active: true, duty_type: @leave)

    holiday = Holiday.find(absence.id)
    assert_equal 2, holiday.used_days_between(@entitlement_period_22.start_date, @entitlement_period_22.end_date), "29 Thu, 30 Fri, 31 Sat (exc)"
    assert_equal 5, holiday.used_days_between(@entitlement_period_23.start_date, @entitlement_period_23.end_date), "1 Sun(exc), 2 Mon, 3 Tue, 4 Wed, 5 Thu, 6 Fri"

    @jessica.update(include_saturday_as_workday: true)
    holiday.reload
    assert_equal 3, holiday.used_days_between(@entitlement_period_22.start_date, @entitlement_period_22.end_date), "29 Thu, 30 Fri, 31 Sat"
    assert_equal 5, holiday.used_days_between(@entitlement_period_23.start_date, @entitlement_period_23.end_date), "1 Sun(exc), 2 Mon, 3 Tue, 4 Wed, 5 Thu, 6 Fri"

    PublicHoliday.create(date: "2 Jan 2023".to_date, description: "New Year's Day")
    holiday.reload
    assert_equal 3, holiday.used_days_between(@entitlement_period_22.start_date, @entitlement_period_22.end_date), "29 Thu, 30 Fri, 31 Sat"
    assert_equal 4, holiday.used_days_between(@entitlement_period_23.start_date, @entitlement_period_23.end_date), "1 Sun(exc), 3 Tue, 4 Wed, 5 Thu, 6 Fri"

    PublicHoliday.create(date: "3 Jan 2023".to_date, description: "New Year's Day Extra!")
    holiday.reload
    assert_equal 3, holiday.used_days_between(@entitlement_period_22.start_date, @entitlement_period_22.end_date), "29 Thu, 30 Fri, 31 Sat"
    assert_equal 3, holiday.used_days_between(@entitlement_period_23.start_date, @entitlement_period_23.end_date), "1 Sun(exc), 3 Tue, 4 Wed, 5 Thu, 6 Fri"

    PublicHoliday.update_all(active: false)
    holiday.reload
    assert_equal 3, holiday.used_days_between(@entitlement_period_22.start_date, @entitlement_period_22.end_date), "29 Thu, 30 Fri, 31 Sat"
    assert_equal 5, holiday.used_days_between(@entitlement_period_23.start_date, @entitlement_period_23.end_date), "1 Sun(exc), 2 Mon, 3 Tue, 4 Wed, 5 Thu, 6 Fri"

    absence.update(active: false)
    holiday.reload
    assert_equal 0, holiday.used_days_between(@entitlement_period_22.start_date, @entitlement_period_22.end_date), "not active"
    assert_equal 0, holiday.used_days_between(@entitlement_period_23.start_date, @entitlement_period_23.end_date), "not active"
  end

  test "holiday used days between checking" do
    # create absence on saturday for a half day
    absence = PlannedAbsence.create(employee: @jessica, start_date: "29 July 2023".to_date, end_date: "29 July 2023".to_date, start_half_day: true, active: true, duty_type: @leave)
    holiday = Holiday.find(absence.id)
    assert_equal 0, holiday.used_days_between(@entitlement_period_23.start_date, @entitlement_period_23.end_date), "employee does not work saturday"

    @jessica.update(include_saturday_as_workday: true)
    holiday.reload
    assert_equal 0.5, holiday.used_days_between(@entitlement_period_23.start_date, @entitlement_period_23.end_date), "half day holiday on saturday"

    assert_equal 0, holiday.used_days_between(@entitlement_period_23.start_date, "10 Jul 2023".to_date), "checking used days until this date not used yet so 0"
    assert_equal 0.5, holiday.used_days_between("11 Jul 2023".to_date, @entitlement_period_23.end_date), "checking booked days from this date not used yet so 0.5"

    @jessica.update(include_saturday_as_workday: false)
    holiday.reload
    assert_equal 0, holiday.used_days_between(@entitlement_period_23.start_date, "10 Jul 2023".to_date), "checking used days until this date not working sat so 0"
    assert_equal 0, holiday.used_days_between("11 Jul 2023".to_date, @entitlement_period_23.end_date), "checking booked days from this date not working sat so 0"
  end
end
