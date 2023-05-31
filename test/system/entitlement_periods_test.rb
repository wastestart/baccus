require "application_system_test_case"

class EntitlementPeriodsTest < ApplicationSystemTestCase
  setup do
    @entitlement_period = entitlement_periods(:one)
    @user = users(:bob)
    sign_in @user
    Flipper.enable :holiday_functionality
  end

  test "visiting the index" do
    visit calendar_index_path
    click_on "Settings"
    click_on "Entitlement Periods"
    assert_selector "h1", text: "Entitlement Periods"
  end

  test "should create entitlement period" do
    visit entitlement_periods_path
    click_on "New"

    fill_in "End date", with: @entitlement_period.end_date + 1.year
    fill_in "Start date", with: @entitlement_period.start_date + 1.year
    click_on "Save"

    assert_current_path entitlement_periods_path
  end

  test "should update Entitlement period" do
    visit entitlement_periods_path
    click_on "Edit", match: :first

    fill_in "End date", with: @entitlement_period.end_date + 1.day
    fill_in "Start date", with: @entitlement_period.start_date + 1.day
    click_on "Save"

    assert_current_path entitlement_periods_path
  end
end
