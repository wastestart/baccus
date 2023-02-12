require "application_system_test_case"

class PublicHolidaysTest < ApplicationSystemTestCase
  setup do
    @public_holiday = public_holidays(:one)
  end

  test "visiting the index" do
    visit public_holidays_url
    assert_selector "h1", text: "Public holidays"
  end

  test "should create public holiday" do
    visit public_holidays_url
    click_on "New public holiday"

    check "Active" if @public_holiday.active
    fill_in "Date", with: @public_holiday.date
    fill_in "Description", with: @public_holiday.description
    click_on "Create Public holiday"

    assert_text "Public holiday was successfully created"
    click_on "Back"
  end

  test "should update Public holiday" do
    visit public_holiday_url(@public_holiday)
    click_on "Edit this public holiday", match: :first

    check "Active" if @public_holiday.active
    fill_in "Date", with: @public_holiday.date
    fill_in "Description", with: @public_holiday.description
    click_on "Update Public holiday"

    assert_text "Public holiday was successfully updated"
    click_on "Back"
  end

  test "should destroy Public holiday" do
    visit public_holiday_url(@public_holiday)
    click_on "Destroy this public holiday", match: :first

    assert_text "Public holiday was successfully destroyed"
  end
end
