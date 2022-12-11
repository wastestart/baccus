require "application_system_test_case"

class PlanModificationReasonsTest < ApplicationSystemTestCase
  setup do
    @plan_modification_reason = plan_modification_reasons(:one)
  end

  test "visiting the index" do
    visit plan_modification_reasons_url
    assert_selector "h1", text: "Plan modification reasons"
  end

  test "should create plan modification reason" do
    visit plan_modification_reasons_url
    click_on "New plan modification reason"

    check "Active" if @plan_modification_reason.active
    fill_in "Description", with: @plan_modification_reason.description
    check "Overrideable" if @plan_modification_reason.overrideable
    click_on "Create Plan modification reason"

    assert_text "Plan modification reason was successfully created"
    click_on "Back"
  end

  test "should update Plan modification reason" do
    visit plan_modification_reason_url(@plan_modification_reason)
    click_on "Edit this plan modification reason", match: :first

    check "Active" if @plan_modification_reason.active
    fill_in "Description", with: @plan_modification_reason.description
    check "Overrideable" if @plan_modification_reason.overrideable
    click_on "Update Plan modification reason"

    assert_text "Plan modification reason was successfully updated"
    click_on "Back"
  end

  test "should destroy Plan modification reason" do
    visit plan_modification_reason_url(@plan_modification_reason)
    click_on "Destroy this plan modification reason", match: :first

    assert_text "Plan modification reason was successfully destroyed"
  end
end
