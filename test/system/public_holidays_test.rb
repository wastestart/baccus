require "application_system_test_case"

class PublicHolidaysTest < ApplicationSystemTestCase
  setup do
    @public_holiday = public_holidays(:one)
    @user = users(:bob)
    sign_in @user    
  end

  test "visiting the index" do
    visit public_holidays_path
    assert_selector "h1", text: "Public Holidays"
  end

  test "should create public holiday" do
    visit public_holidays_path
    click_on "New"

    check "Active" if @public_holiday.active
    fill_in "Date", with: @public_holiday.date + 17.days
    fill_in "Description", with: "Yay it's a holiday!"
    click_on "Save"

    assert_current_path public_holidays_path
  end

  test "should update Public holiday" do
    visit public_holidays_path
    click_on "Edit", match: :first

    check "Active" if @public_holiday.active
    fill_in "Description", with: "new description"
    click_on "Save"

    assert_current_path public_holidays_path
  end
end
