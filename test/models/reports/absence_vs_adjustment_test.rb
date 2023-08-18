require "test_helper"

class AbsenceVsAdjustmentTest < ActiveSupport::TestCase
  setup do
    @employee_one = employees(:one)
    @employee_two = employees(:two)

    @sick = duty_types(:two)
    @sick.update(report_missing_adjustment: true)
    @leave = duty_types(:three)
    @leave.update(report_missing_adjustment: false)
    @adjustment_reason = adjustment_reasons(:one)

    @start_date = Date.new(2023, 5, 1)
    @sick_absence = PlannedAbsence.create!(employee_id: @employee_one.id, duty_type_id: @sick.id, start_date: @start_date, end_date: @start_date + 6.days)
    @leave_absence = PlannedAbsence.create!(employee_id: @employee_one.id, duty_type_id: @leave.id, start_date: @start_date + 7.days, end_date: @start_date + 13.days)

    @sick_absence_two = PlannedAbsence.create!(employee_id: @employee_two.id, duty_type_id: @sick.id, start_date: @start_date, end_date: @start_date + 6.days)
    Current.user = users(:bob)
    sarah = users(:sarah)
    sarah.update(restricted_locations: [@employee_one.location_id])
  end

  test "absence vs adjustment no adjustments" do
    params = {report_parameters: {location_id: @employee_one.location_id, all: "false"}, date: {year: @start_date.year, month: @start_date.month}}
    report = Reports::AbsenceVsAdjustment.run(params)
    assert_equal 5, report.length, "Should be 5 days M-F, for sickness, nothing for leave"
    assert_equal @sick_absence.start_date.strftime("%d/%m/%Y"), report[0].absence_date

    @employee_one.update(include_saturday_as_workday: true)
    report = Reports::AbsenceVsAdjustment.run(params)
    assert_equal 6, report.length, "Should be 6 days M-S, for sickness, nothing for leave"

    params = {report_parameters: {location_id: nil, all: "false"}, date: {year: @start_date.year, month: @start_date.month}}
    report = Reports::AbsenceVsAdjustment.run(params)
    assert_equal 11, report.length, "Should be 6 days M-S for one, 5 days for two, for sickness, nothing for leave"

    Current.user = users(:sarah)
    params = {report_parameters: {location_id: nil, all: "false"}, date: {year: @start_date.year, month: @start_date.month}}
    report = Reports::AbsenceVsAdjustment.run(params)
    assert_equal 6, report.length, "Should be 6 days M-S for one, 5 days for two are removed because restricted location, for sickness, nothing for leave"
  end

  test "absence vs adjustment with adjustments" do
    Adjustment.create!(employee_id: @employee_one.id, adjustment_reason_id: @adjustment_reason.id, date: @start_date, amount: 1.0)
    Adjustment.create!(employee_id: @employee_one.id, adjustment_reason_id: @adjustment_reason.id, date: @start_date + 1.days, amount: 1.0)

    params = {report_parameters: {location_id: @employee_one.location_id, all: "false"}, date: {year: @start_date.year, month: @start_date.month}}
    report = Reports::AbsenceVsAdjustment.run(params)
    assert_equal 3, report.length, "Should be 3 days M-F, for sickness, nothing for leave"
    assert_equal (@sick_absence.start_date + 2.days).strftime("%d/%m/%Y"), report[0].absence_date

    params = {report_parameters: {location_id: @employee_one.location_id, all: "true"}, date: {year: @start_date.year, month: @start_date.month}}
    report = Reports::AbsenceVsAdjustment.run(params)
    assert_equal 5, report.length, "Should be 5 days M-F, for sickness, nothing for leave"
    assert_equal @sick_absence.start_date.strftime("%d/%m/%Y"), report[0].absence_date
    assert_equal @adjustment_reason.description, report[0].adjustment_reason

    Adjustment.create!(employee_id: @employee_two.id, adjustment_reason_id: @adjustment_reason.id, date: @start_date + 1.days, amount: 1.0)
    params = {report_parameters: {location_id: nil, all: "false"}, date: {year: @start_date.year, month: @start_date.month}}
    report = Reports::AbsenceVsAdjustment.run(params)
    assert_equal 7, report.length, "Should be 3 days M-F for one and 4 days M-F for two, for sickness, nothing for leave"

    params = {report_parameters: {location_id: nil, all: "true"}, date: {year: @start_date.year, month: @start_date.month}}
    report = Reports::AbsenceVsAdjustment.run(params)
    assert_equal 10, report.length, "Should be 5 days M-F for one and 5 days M-F for two, for sickness, nothing for leave"

    Current.user = users(:sarah)
    params = {report_parameters: {location_id: nil, all: "true"}, date: {year: @start_date.year, month: @start_date.month}}
    report = Reports::AbsenceVsAdjustment.run(params)
    assert_equal 5, report.length, "Should be 5 days M-F for one and 5 days M-F for two are removed as restricted locations, for sickness, nothing for leave"
  end

  test "view is readonly" do
    assert AbsenceAdjustment.first.readonly?
  end
end
