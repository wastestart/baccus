require "application_system_test_case"

class ExtraHolidayEntitlementReasonsTest < ApplicationSystemTestCase
  setup do
    @extra_holiday_entitlement_reason = extra_holiday_entitlement_reasons(:one)
    @user = users(:bob)
    sign_in @user
    Flipper.enable :holiday_functionality
  end

  test "visiting the index" do
    visit extra_holiday_entitlement_reasons_path
    assert_selector "h1", text: "Extra Holiday Entitlement Reasons"
    assert_selector "td", text: "Good Egg"
  end

  test "should create extra holiday entitlement reason" do
    visit extra_holiday_entitlement_reasons_path
    click_on "New"

    fill_in "Default days", with: @extra_holiday_entitlement_reason.default_days
    fill_in "Description", with: "New Reason"
    click_on "Save"

    assert_current_path extra_holiday_entitlement_reasons_path

    assert_selector "td", text: "New Reason"
  end

  test "should update Extra holiday entitlement reason" do
    visit extra_holiday_entitlement_reasons_path
    click_on "Edit", match: :first

    fill_in "Default days", with: 22
    fill_in "Description", with: "Updated Reasons"
    click_on "Save"


    assert_current_path extra_holiday_entitlement_reasons_path
  end
end
