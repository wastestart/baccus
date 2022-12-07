require "application_system_test_case"

class AdjustmentReasonsTest < ApplicationSystemTestCase
  setup do
    @adjustment_reason = adjustment_reasons(:one)
  end

  test "visiting the index" do
    visit adjustment_reasons_url
    assert_selector "h1", text: "Adjustment reasons"
  end

  test "should create adjustment reason" do
    visit adjustment_reasons_url
    click_on "New adjustment reason"

    check "Active" if @adjustment_reason.active
    fill_in "Adjustment type", with: @adjustment_reason.adjustment_type_id
    fill_in "Amount", with: @adjustment_reason.amount
    fill_in "Description", with: @adjustment_reason.description
    click_on "Create Adjustment reason"

    assert_text "Adjustment reason was successfully created"
    click_on "Back"
  end

  test "should update Adjustment reason" do
    visit adjustment_reason_url(@adjustment_reason)
    click_on "Edit this adjustment reason", match: :first

    check "Active" if @adjustment_reason.active
    fill_in "Adjustment type", with: @adjustment_reason.adjustment_type_id
    fill_in "Amount", with: @adjustment_reason.amount
    fill_in "Description", with: @adjustment_reason.description
    click_on "Update Adjustment reason"

    assert_text "Adjustment reason was successfully updated"
    click_on "Back"
  end

  test "should destroy Adjustment reason" do
    visit adjustment_reason_url(@adjustment_reason)
    click_on "Destroy this adjustment reason", match: :first

    assert_text "Adjustment reason was successfully destroyed"
  end
end
