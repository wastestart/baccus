require "test_helper"

# Testing PlannedAbsence.holiday_days_per_entitlement_period
class PlannedHolidayAbsenceTest < ActiveSupport::TestCase
  include ActiveJob::TestHelper # needed for assert_enqueued_with helper

  def setup
    @jessica = employees(:three) # no entitlement periods in the fixtures
    create_holiday_entitlements(@jessica)
    @jessica.update(include_saturday_as_workday: false)
    @leave = duty_types(:three)
    @sick = duty_types(:two)
    @entitlement_period_22 = entitlement_periods(:one)
    @entitlement_period_23 = entitlement_periods(:two)
  end

  test "planned absence check holiday absence counts" do
    absence = PlannedAbsence.create(employee: @jessica, start_date: "29 Dec 2022".to_date, end_date: "6 Jan 2023".to_date, active: true, duty_type: @leave)

    holidays_per_period = absence.holiday_days_per_entitlement_period
    assert_equal 2, holidays_per_period.count
    assert_equal 2, holidays_per_period.find { |period| period[:entitlement_period_id] == @entitlement_period_22.id }[:days], "29 Thu, 30 Fri, 31 Sat (exc)"
    assert_equal 5, holidays_per_period.find { |period| period[:entitlement_period_id] == @entitlement_period_23.id }[:days], "1 Sun(exc), 2 Mon, 3 Tue, 4 Wed, 5 Thu, 6 Fri"

    @jessica.update(include_saturday_as_workday: true)
    holidays_per_period = absence.holiday_days_per_entitlement_period
    assert_equal 2, holidays_per_period.count
    assert_equal 3, holidays_per_period.find { |period| period[:entitlement_period_id] == @entitlement_period_22.id }[:days], "29 Thu, 30 Fri, 31 Sat"
    assert_equal 5, holidays_per_period.find { |period| period[:entitlement_period_id] == @entitlement_period_23.id }[:days], "1 Sun(exc), 2 Mon, 3 Tue, 4 Wed, 5 Thu, 6 Fri"

    PublicHoliday.create(date: "2 Jan 2023".to_date, description: "New Year's Day")
    holidays_per_period = absence.holiday_days_per_entitlement_period
    assert_equal 2, holidays_per_period.count
    assert_equal 3, holidays_per_period.find { |period| period[:entitlement_period_id] == @entitlement_period_22.id }[:days], "29 Thu, 30 Fri, 31 Sat"
    assert_equal 4, holidays_per_period.find { |period| period[:entitlement_period_id] == @entitlement_period_23.id }[:days], "1 Sun(exc), 3 Tue, 4 Wed, 5 Thu, 6 Fri"

    PublicHoliday.create(date: "3 Jan 2023".to_date, description: "New Year's Day Extra!")
    holidays_per_period = absence.holiday_days_per_entitlement_period
    assert_equal 2, holidays_per_period.count
    assert_equal 3, holidays_per_period.find { |period| period[:entitlement_period_id] == @entitlement_period_22.id }[:days], "29 Thu, 30 Fri, 31 Sat"
    assert_equal 3, holidays_per_period.find { |period| period[:entitlement_period_id] == @entitlement_period_23.id }[:days], "1 Sun(exc), 3 Tue, 4 Wed, 5 Thu, 6 Fri"

    PublicHoliday.update_all(active: false)
    holidays_per_period = absence.holiday_days_per_entitlement_period
    assert_equal 2, holidays_per_period.count
    assert_equal 3, holidays_per_period.find { |period| period[:entitlement_period_id] == @entitlement_period_22.id }[:days], "29 Thu, 30 Fri, 31 Sat"
    assert_equal 5, holidays_per_period.find { |period| period[:entitlement_period_id] == @entitlement_period_23.id }[:days], "1 Sun(exc), 2 Mon, 3 Tue, 4 Wed, 5 Thu, 6 Fri"

    absence.update(active: false)
    holidays_per_period = absence.holiday_days_per_entitlement_period
    assert_equal 2, holidays_per_period.count
    assert_equal 0, holidays_per_period.find { |period| period[:entitlement_period_id] == @entitlement_period_22.id }[:days], "not active"
    assert_equal 0, holidays_per_period.find { |period| period[:entitlement_period_id] == @entitlement_period_23.id }[:days], "not active"
  end

  test "planned absence check sick absence counts" do
    absence = PlannedAbsence.create(employee: @jessica, start_date: "29 Dec 2022".to_date, end_date: "6 Jan 2023".to_date, active: true, duty_type: @sick)

    holidays_per_period = absence.holiday_days_per_entitlement_period
    assert_equal 2, holidays_per_period.count
    assert_equal 0, holidays_per_period.find { |period| period[:entitlement_period_id] == @entitlement_period_22.id }[:days], "not holiday type"
    assert_equal 0, holidays_per_period.find { |period| period[:entitlement_period_id] == @entitlement_period_23.id }[:days], "not holiday type"
  end

  test "absence should queue job to calculate the used holiday days" do
    assert_enqueued_with(job: CalculateEmployeeEntitlementUsedDaysJob) do
      PlannedAbsence.create(employee: @jessica, start_date: "29 Dec 2022".to_date, end_date: "6 Jan 2023".to_date, active: true, duty_type: @leave)
    end

    absence = PlannedAbsence.create(employee: @jessica, start_date: "29 Dec 2022".to_date, end_date: "6 Jan 2023".to_date, active: false, duty_type: @leave)

    assert_enqueued_with(job: CalculateEmployeeEntitlementUsedDaysJob) do
      absence.update(active: true)
    end
  end

  test "planned absence entitlement counts for employee" do
    PlannedAbsence.create(employee: @jessica, start_date: "29 Dec 2022".to_date, end_date: "6 Jan 2023".to_date, active: true, duty_type: @leave)
    PlannedAbsence.create(employee: @jessica, start_date: "1 May 2023".to_date, end_date: "8 May 2023".to_date, active: true, duty_type: @leave)

    @jessica.calculate_entitlement_period_used_days
    assert_equal 2, EmployeeEntitlementPeriod.find_by(employee: @jessica, entitlement_period: @entitlement_period_22).used_days, "29 Thu, 30 Fri, 31 Sat (exc)"
    assert_equal 11, EmployeeEntitlementPeriod.find_by(employee: @jessica, entitlement_period: @entitlement_period_23).used_days, "Jan: 1 Sun(exc), 2 Mon, 3 Tue, 4 Wed, 5 Thu, 6 Fri May: 1 Mon, 2 Tue, 3 Wed, 4 Thu, 5 Fri, 6 Sat (exc), 7 Sun(exc), 8 Mon"

    @jessica.update(include_saturday_as_workday: true)
    @jessica.calculate_entitlement_period_used_days
    assert_equal 3, EmployeeEntitlementPeriod.find_by(employee: @jessica, entitlement_period: @entitlement_period_22).used_days, "29 Thu, 30 Fri, 31 Sat"
    assert_equal 12, EmployeeEntitlementPeriod.find_by(employee: @jessica, entitlement_period: @entitlement_period_23).used_days, "Jan: 1 Sun(exc), 2 Mon, 3 Tue, 4 Wed, 5 Thu, 6 Fri May: 1 Mon, 2 Tue, 3 Wed, 4 Thu, 5 Fri, 6 Sat, 7 Sun(exc), 8 Mon"
  end

  test "planned absence check half day counts" do
    absence = PlannedAbsence.create(employee: @jessica, start_date: "29 Dec 2022".to_date, end_date: "29 Dec 2022".to_date, active: true, duty_type: @leave, start_half_day: false, end_half_day: false)
    holidays_per_period = absence.holiday_days_per_entitlement_period
    assert_equal 1, holidays_per_period.count
    assert_equal 1, holidays_per_period.find { |period| period[:entitlement_period_id] == @entitlement_period_22.id }[:days], "1 day off"

    absence.update(start_half_day: true, end_half_day: true)

    holidays_per_period = absence.holiday_days_per_entitlement_period
    assert_equal 1, holidays_per_period.count
    assert_equal 0.5, holidays_per_period.find { |period| period[:entitlement_period_id] == @entitlement_period_22.id }[:days], "date range is one day so count only 1/2 day"

    absence.update(end_date: "30 Dec 2022".to_date)
    holidays_per_period = absence.holiday_days_per_entitlement_period
    assert_equal 1, holidays_per_period.find { |period| period[:entitlement_period_id] == @entitlement_period_22.id }[:days], "half day on 29, half day on 30"

    absence.update(end_date: "31 Dec 2022".to_date)
    holidays_per_period = absence.holiday_days_per_entitlement_period
    assert_equal 1.5, holidays_per_period.find { |period| period[:entitlement_period_id] == @entitlement_period_22.id }[:days], "half day on 29, full day on 30, 31 saturday so not counted"

    @jessica.update(include_saturday_as_workday: true)
    holidays_per_period = absence.holiday_days_per_entitlement_period
    assert_equal 2, holidays_per_period.find { |period| period[:entitlement_period_id] == @entitlement_period_22.id }[:days], "half day on 29, full day on 30, half day on saturday (working day)"

    absence.update(end_date: "2 Jan 2023".to_date)
    holidays_per_period = absence.holiday_days_per_entitlement_period
    assert_equal 2, holidays_per_period.count
    assert_equal 2.5, holidays_per_period.find { |period| period[:entitlement_period_id] == @entitlement_period_22.id }[:days], "half day on 29, full day on 30, full day on saturday (working day)"
    assert_equal 0.5, holidays_per_period.find { |period| period[:entitlement_period_id] == @entitlement_period_23.id }[:days], "half day on monday"
  end
end
