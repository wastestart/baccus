require "test_helper"

class HolidaysTest < ActionDispatch::IntegrationTest
  setup do
    @sarah = users(:sarah)
    @employee = employees(:five)
    @leave = duty_types(:three)
    @entitlement_period_2023 = entitlement_periods(:two)
    @employee.employee_entitlement_periods.delete_all
    @employee_entitlement = EmployeeEntitlementPeriod.create(employee_id: @employee.id, entitlement_period_id: @entitlement_period_2023.id, contract_holiday_days: 20, carried_forward: 5)

    @start_date = "5 June 2023".to_date
    @end_date = "11 June 2023".to_date
    perform_enqueued_jobs do
      @holiday = Holiday.create(start_date: @start_date, end_date: @end_date, notes: "Test holiday", employee_id: @employee.id, duty_type_id: @leave.id)   
    end
    
    @employee_entitlement.reload
    assert_equal 5, @employee_entitlement.used_days, @entitlement_period_2023.start_date.to_s
    assert_equal 20, @employee_entitlement.remaining_days
  end

  test "should create holiday for employee" do
    sign_in @sarah

    get new_employee_holiday_path(@employee)
    assert_response :success

    assert_difference("Holiday.count") do
      post employee_holidays_path(@employee), params: { holiday: { duty_type_id: @holiday.duty_type_id, employee_id: @holiday.employee_id, end_date: @holiday.end_date + 8.day, notes: @holiday.notes, start_date: @holiday.start_date + 8.day } }
    end

    assert_redirected_to employee_path(@employee, {tab: "holidays"}) 

    @employee_entitlement.reload
    assert_equal 10, @employee_entitlement.used_days, "Used days should be 10 and doesn't require job due to refresh on screen"
    assert_equal 15, @employee_entitlement.remaining_days
  end

  test "should update holiday for employee" do
    sign_in @sarah

    get edit_employee_holiday_path(@employee, @holiday)
    assert_response :success

    assert_no_difference("Holiday.count") do
      perform_enqueued_jobs do
        patch employee_holiday_path(@employee, @holiday), params: { holiday: { duty_type_id: @holiday.duty_type_id, employee_id: @holiday.employee_id, end_date: @end_date + 5.day, notes: @holiday.notes, start_date: @start_date  + 8.day, active: false } }
      end
    end

    assert_redirected_to employee_path(@employee, {tab: "holidays"})
    @holiday.reload
    assert_equal @holiday.start_date, @start_date + 8.day
    assert_equal @holiday.end_date, @end_date + 5.day
    assert_equal @holiday.active, false

    @employee_entitlement.reload
    assert_equal 0, @employee_entitlement.used_days, "no longer active so used days should be 0 and doesn't require job due to refresh on screen"
    assert_equal 25, @employee_entitlement.remaining_days
  end
end
