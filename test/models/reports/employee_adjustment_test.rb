require "test_helper"

class EmployeeAdjustmentTest < ActiveSupport::TestCase

  setup do 
    @this_month = Date.today.beginning_of_month
    @next_month = @this_month.next_month
    employee_one = employees(:one)
    employee_two = employees(:two)
    adjustment_reason = adjustment_reasons(:one)
    Adjustment.create(employee_id: employee_one.id, date: @this_month, adjustment_reason_id: adjustment_reason.id, amount: 100, spoke_to: "John", details: "Details")
    Adjustment.create(employee_id: employee_one.id, date: @this_month, adjustment_reason_id: adjustment_reason.id, amount: -100, spoke_to: "John", details: "Details")
    Adjustment.create(employee_id: employee_two.id, date: @this_month, adjustment_reason_id: adjustment_reason.id, amount: +100, spoke_to: "John", details: "Details")
    Adjustment.create(employee_id: employee_one.id, date: @next_month, adjustment_reason_id: adjustment_reason.id, amount: 100, spoke_to: "John", details: "Details")
    Adjustment.create(employee_id: employee_two.id, date: @next_month, adjustment_reason_id: adjustment_reason.id, amount: +100, spoke_to: "John", details: "Details")
    Adjustment.create(employee_id: employee_two.id, date: @next_month, adjustment_reason_id: adjustment_reason.id, amount: -100, spoke_to: "John", details: "Details")
  end

  test "should be get data and filter by location" do
    params = {report_parameters: {location_id: locations(:one).id}, date: {year: @this_month.year, month: @this_month.month}}
    employee_adjustments = Reports::EmployeeAdjustment.run(params)
    assert_equal 2, employee_adjustments.count

    params = {report_parameters: {location_id: locations(:two).id}, date: {year: @this_month.year, month: @this_month.month}}
    employee_adjustments = Reports::EmployeeAdjustment.run(params)
    assert_equal 1, employee_adjustments.count

    params = {report_parameters: {location_id: nil}, date: {year: @this_month.year, month: @this_month.month}}
    employee_adjustments = Reports::EmployeeAdjustment.run(params)
    assert_equal 3, employee_adjustments.count

    params = {report_parameters: {location_id: locations(:one).id}, date: {year: @next_month.year, month: @next_month.month}}
    employee_adjustments = Reports::EmployeeAdjustment.run(params)
    assert_equal 1, employee_adjustments.count

    params = {report_parameters: {location_id: locations(:two).id}, date: {year: @next_month.year, month: @next_month.month}}
    employee_adjustments = Reports::EmployeeAdjustment.run(params)
    assert_equal 2, employee_adjustments.count

    params = {date: {year: @next_month.year, month: @next_month.month}}
    employee_adjustments = Reports::EmployeeAdjustment.run(params)
    assert_equal 3, employee_adjustments.count
  end
end

# <ActionController::Parameters {"date"=>{"month"=>"3", "year"=>"2023"}, "report_parameters"=>{"date"=>"2023-03-01", "end_date"=>"", "location_id"=>"", "route_type_id"=>"", "schedule_name"=>"", "start_date"=>""}, "controller"=>"report_sections", "action"=>"show", "id"=>"3"} permitted: false>