require "application_system_test_case"

class EntitlementPeriodEmployeesTest < ApplicationSystemTestCase
  setup do
    @user = users(:sarah)
    sign_in @user      
    Flipper.enable :holiday_functionality  
  end

  test "visiting the index" do
    visit entitlement_period_employees_path
    assert_selector "h1", text: "Employee Entitlements"

    click_on "Edit", match: :first

    click_on "back_path", match: :first

    assert_selector "h1", text: "Employee Entitlements"
  end
end
