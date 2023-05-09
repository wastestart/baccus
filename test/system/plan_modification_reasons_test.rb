require "application_system_test_case"

class PlanModificationReasonsTest < ApplicationSystemTestCase
  setup do
    @plan_modification_reason = plan_modification_reasons(:one)
    @user = users(:bob)
    sign_in @user        
  end

  test "visiting the index" do
    visit plan_modification_reasons_path
    assert_selector "h1", text: "Plan Modification Reasons"
  end

  test "should create plan modification reason" do
    visit plan_modification_reasons_path
    click_on "New"

    check "Active" if @plan_modification_reason.active
    fill_in "Description", with: "New Reason"
    check "Overrideable" if @plan_modification_reason.overrideable
    click_on "Save"

    assert_current_path plan_modification_reasons_path
  end

  test "should update Plan modification reason" do
    visit plan_modification_reasons_path
    click_on "Edit", match: :first

    check "Active" if @plan_modification_reason.active
    fill_in "Description", with: "update this reason"
    check "Overrideable" if @plan_modification_reason.overrideable
    click_on "Save"

    assert_current_path plan_modification_reasons_path
  end
end
