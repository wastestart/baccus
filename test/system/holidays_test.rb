require "application_system_test_case"

class HolidaysTest < ApplicationSystemTestCase
  setup do
    @sarah = users(:sarah)
    @employee = employees(:five)
    @leave = duty_types(:three)
    @entitlement_period_2023 = entitlement_periods(:two)
    @employee.employee_entitlement_periods.delete_all
    @employee_entitlement = EmployeeEntitlementPeriod.create(employee_id: @employee.id, entitlement_period_id: @entitlement_period_2023.id, contract_holiday_days: 20, carried_forward: 5)

    @start_date = "5 June 2023".to_date
    @end_date = "12 June 2023".to_date

    sign_in @sarah
    Flipper.enable :holiday_functionality
  end

  test "should create holiday for employee" do
    visit root_path
    click_on "Employees"
    click_on @employee.name

    click_on "Holiday Entitlement"

    click_on "New Holiday"

    fill_in "Start Date", with: @start_date
    fill_in "End Date", with: @end_date
    select "leave", from: "Reason"

    click_on "Save"

    assert_current_path employee_path(@employee, {tab: "holidays"})

    assert_selector "p", text: "19"
  end
end
