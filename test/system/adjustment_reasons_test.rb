require "application_system_test_case"

class AdjustmentReasonsTest < ApplicationSystemTestCase
  setup do
    @adjustment_reason = adjustment_reasons(:one)
    @user = users(:bob)
    sign_in @user
  end

  test "visiting the index" do
    visit adjustment_reasons_path
    assert_selector "h1", text: "Adjustment Reasons"
  end

  test "should create adjustment reason" do
    visit adjustment_reasons_path
    click_on "New"

    check "Active" if @adjustment_reason.active
    select "One", from: "Type"
    fill_in "Amount", with: @adjustment_reason.amount
    fill_in "Description", with: @adjustment_reason.description
    click_on "Save"

    assert_current_path adjustment_reasons_path
  end

  test "should update Adjustment reason" do
    visit adjustment_reasons_path
    click_on "Edit", match: :first

    check "Active" if @adjustment_reason.active
    select "One", from: "Type"
    fill_in "Amount", with: @adjustment_reason.amount
    fill_in "Description", with: @adjustment_reason.description
    click_on "Save"

    assert_current_path adjustment_reasons_path
  end
end
