require "test_helper"

class EmployeeAdjustmentTest < ActiveSupport::TestCase
  setup do
    @this_month = Date.today.beginning_of_month
    @next_month = @this_month.next_month
    @employee_one = employees(:one)
    @employee_two = employees(:two)
    adjustment_reason = adjustment_reasons(:one)
    Adjustment.create(employee_id: @employee_one.id, date: @this_month, adjustment_reason_id: adjustment_reason.id, amount: 100, spoke_to: "John", details: "Details")
    Adjustment.create(employee_id: @employee_one.id, date: @this_month + 1.days, adjustment_reason_id: adjustment_reason.id, amount: -100, spoke_to: "John", details: "Details")
    Adjustment.create(employee_id: @employee_two.id, date: @this_month, adjustment_reason_id: adjustment_reason.id, amount: +100, spoke_to: "Jessica", details: "Some Details")
    Adjustment.create(employee_id: @employee_one.id, date: @next_month, adjustment_reason_id: adjustment_reason.id, amount: 100, spoke_to: "John", details: "Details")
    Adjustment.create(employee_id: @employee_two.id, date: @next_month, adjustment_reason_id: adjustment_reason.id, amount: +100, spoke_to: "John", details: "Details")
    Adjustment.create(employee_id: @employee_two.id, date: @next_month + 1.days, adjustment_reason_id: adjustment_reason.id, amount: -100, spoke_to: "John", details: "Details")

    @bob = users(:bob)
    Current.user = @bob
    @sarah = users(:sarah)
    @sarah.update(restricted_locations: [@employee_one.location_id])
  end

  test "should be get data and filter by location" do
    run_standard_tests(nil)
  end

  test "should be get data and filter by location and employment ends in future" do
    run_standard_tests(Time.zone.now + 356.days)
  end

  test "should be respect the restricted_locations on user" do
    params = {report_parameters: {location_id: nil, include_agency: "false"}, date: {year: @this_month.year, month: @this_month.month}}
    employee_adjustments = Reports::EmployeeAdjustment.run(params)
    assert_equal 3, employee_adjustments.count

    Current.user = @sarah
    employee_adjustments = Reports::EmployeeAdjustment.run(params)
    assert_equal 2, employee_adjustments.count
  end

  test "should be get the correct data" do
    params = {report_parameters: {location_id: locations(:two).id, include_agency: "false"}, date: {year: @this_month.year, month: @this_month.month}}
    employee_adjustments = Reports::EmployeeAdjustment.run(params)
    assert_equal 1, employee_adjustments.count

    employee_adjustment = employee_adjustments.first
    assert_equal @employee_two.id, employee_adjustment.employee_id
    assert_equal 100, employee_adjustment.amount
    assert_equal "Jessica", employee_adjustment.spoke_to
    assert_equal "Some Details", employee_adjustment.details
    assert_equal @employee_two.location.name, employee_adjustment.location
    assert_equal @employee_two.name, employee_adjustment.name
    assert_equal @employee_two.employee_role.description, employee_adjustment.role
  end

  test "should be get data even if employee is inactive" do
    @employee_one.update!(active: false)
    params = {report_parameters: {location_id: @employee_one.location_id, include_agency: "false"}, date: {year: @this_month.year, month: @this_month.month}}
    employee_adjustments = Reports::EmployeeAdjustment.run(params)
    assert_equal 2, employee_adjustments.count
  end

  test "should be get data and filter by include_agency" do
    params = {report_parameters: {location_id: locations(:one).id, include_agency: "false"}, date: {year: @this_month.year, month: @this_month.month}}
    employee_adjustments = Reports::EmployeeAdjustment.run(params)
    assert_equal 2, employee_adjustments.count

    @employee_one.update!(agency: true)
    employee_adjustments = Reports::EmployeeAdjustment.run(params)
    assert_equal 0, employee_adjustments.count

    params = {report_parameters: {location_id: locations(:one).id, include_agency: "true"}, date: {year: @this_month.year, month: @this_month.month}}
    employee_adjustments = Reports::EmployeeAdjustment.run(params)
    assert_equal 2, employee_adjustments.count
  end

  test "don't include adjustments for employees that have left" do
    @employee_one.update!(employment_end_date: Date.today.beginning_of_month)
    params = {report_parameters: {location_id: locations(:one).id, include_agency: "false"}, date: {year: @this_month.year, month: @this_month.month}}
    employee_adjustments = Reports::EmployeeAdjustment.run(params)
    assert_equal 1, employee_adjustments.count, "has 2 adjustments but the second adjustment is after employment end date"
  end

  private

  def run_standard_tests(employment_end_date = nil)
    @employee_one.update!(employment_end_date: employment_end_date)
    @employee_two.update!(employment_end_date: employment_end_date)
    params = {report_parameters: {location_id: locations(:one).id, include_agency: "false"}, date: {year: @this_month.year, month: @this_month.month}}
    employee_adjustments = Reports::EmployeeAdjustment.run(params)
    assert_equal 2, employee_adjustments.count

    params = {report_parameters: {location_id: locations(:two).id, include_agency: "false"}, date: {year: @this_month.year, month: @this_month.month}}
    employee_adjustments = Reports::EmployeeAdjustment.run(params)
    assert_equal 1, employee_adjustments.count

    params = {report_parameters: {location_id: nil, include_agency: "false"}, date: {year: @this_month.year, month: @this_month.month}}
    employee_adjustments = Reports::EmployeeAdjustment.run(params)
    assert_equal 3, employee_adjustments.count

    params = {report_parameters: {location_id: locations(:one).id, include_agency: "false"}, date: {year: @next_month.year, month: @next_month.month}}
    employee_adjustments = Reports::EmployeeAdjustment.run(params)
    assert_equal 1, employee_adjustments.count

    params = {report_parameters: {location_id: locations(:two).id, include_agency: "false"}, date: {year: @next_month.year, month: @next_month.month}}
    employee_adjustments = Reports::EmployeeAdjustment.run(params)
    assert_equal 2, employee_adjustments.count

    params = {report_parameters: {location_id: nil, include_agency: "false"}, date: {year: @next_month.year, month: @next_month.month}}
    employee_adjustments = Reports::EmployeeAdjustment.run(params)
    assert_equal 3, employee_adjustments.count
  end
end
