require "application_system_test_case"

class EmployeeEntitlementPeriodsTest < ApplicationSystemTestCase
  setup do
    @employee = employees(:three) # no entitlement periods in the fixtures
    @employee_no_extras = employees(:five) # no entitlement periods in the fixtures
    @user = users(:bob)

    @employee.update(contract_holiday_days: 22)
    @extra_holiday_entitlement_reason_id = extra_holiday_entitlement_reasons(:one).id
    @employee.employee_extra_entitlements.create!(extra_holiday_entitlement_reason_id: @extra_holiday_entitlement_reason_id, days: 1)
    @employee.employee_extra_entitlements.create!(extra_holiday_entitlement_reason_id: @extra_holiday_entitlement_reason_id, days: 0.5)
    @employee_no_extras.update(contract_holiday_days: 19)

    sign_in @user
    Flipper.enable :holiday_functionality
  end

  test "should create employee entitlement period" do
    visit employee_path(@employee)
    click_on "Holiday Entitlement"

    click_on "Actions"
    assert_selector "a", text: "Create entitlement for 01/01/22 to 31/12/22"
    assert_selector "a", text: "Create entitlement for 01/01/23 to 31/12/23"
    click_on "Create entitlement for 01/01/22 to 31/12/22"

    assert_current_path employee_path(@employee, params: {tab: "holidays"})

    assert_selector "td", text: "01/01/2022"

    click_on "Actions"

    assert_selector "a", text: "Create entitlement for 01/01/22 to 31/12/22", count: 0
    assert_selector "a", text: "Create entitlement for 01/01/23 to 31/12/23"
  end

  test "should update employee entitlement period" do
    visit employee_path(@employee)
    click_on "Holiday Entitlement"

    click_on "Actions"
    click_on "Create entitlement for 01/01/22 to 31/12/22"

    assert_current_path employee_path(@employee, params: {tab: "holidays"})
    assert_selector "td", text: "22"

    click_on "01/01/2022", match: :first

    fill_in "Contract holiday days", with: "43"
    click_on "Save"

    assert_current_path employee_path(@employee, params: {tab: "holidays"})
    assert_selector "td", text: "43"
  end

  test "should update add extra entitlement" do
    visit employee_path(@employee_no_extras)
    click_on "Holiday Entitlement"

    click_on "Actions"
    click_on "Create entitlement for 01/01/22 to 31/12/22"
    assert_current_path employee_path(@employee_no_extras, params: {tab: "holidays"})
    assert_selector "td", text: "01/01/2022"

    click_on "01/01/2022", match: :first

    fill_in "Contract holiday days", with: "20"
    fill_in "Carried forward", with: "3"

    click_on "Add"
    select "Reason 1", from: "Reason"
    # days should be set to 3.5 from default
    fill_in "Notes", with: "Test"

    click_on "Save"
    assert_selector "td", text: "26.5", count: 3 # the annual entitlement, the remaining days and on the progress bar
  end
end
