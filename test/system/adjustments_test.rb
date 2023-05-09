require "application_system_test_case"

class AdjustmentsTest < ApplicationSystemTestCase
  setup do
    @adjustment = adjustments(:one)
    @user = users(:bob)
    sign_in @user    
  end

  test "visiting the index" do
    visit adjustments_path
    assert_selector "h1", text: "Adjustments"
  end

  test "should create adjustment" do
    visit adjustments_path
    click_on "New"

    select "MyString1", from: "Reason"
    fill_in "Date", with: @adjustment.date
    fill_in "Details", with: @adjustment.details

    amount_field = find_field("Amount")
    assert_equal "9.99", amount_field.value

    # Find the SlimSelect dropdown element for employee
    select_element = find(".ss-single-selected")
    select_element.click
    option_element = find(".ss-option", text: "Trent Reznor")
    option_element.click

    fill_in "Spoke To", with: @adjustment.spoke_to
    click_on "Save"

    assert_current_path adjustments_path
  end

  test "should update Adjustment" do
    visit adjustments_path
    click_on "Edit", match: :first

    select "MyString2", from: "Reason"
    amount_field = find_field("Amount")
    assert_equal "-9.99", amount_field.value
    click_on "Save"

    assert_current_path adjustments_path
  end
end
