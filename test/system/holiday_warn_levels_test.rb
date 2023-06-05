require "application_system_test_case"

class HolidayWarnLevelsTest < ApplicationSystemTestCase
  setup do
    @holiday_warn_level = holiday_warn_levels(:one)
    @user = users(:bob)
    sign_in @user
    Flipper.enable :holiday_functionality
  end

  test "visiting the index" do
    visit holiday_warn_levels_path
    assert_selector "h1", text: "Holiday Warn Levels"
  end

  test "should create holiday warn level" do
    visit holiday_warn_levels_path
    click_on "New"

    select "MyString1", from: "Location"
    select "MyString1", from: "Role"
    # check "Overridable" # not using this just now
    fill_in "Stop level", with: 10
    fill_in "Warn level", with: 5
    click_on "Save"


    assert_current_path holiday_warn_levels_path
  end

  test "should update Holiday warn level" do
    visit root_path
    click_on "Settings"
    click_on "Holiday Warn Levels"

    click_on "Edit", match: :first

    # check "Overridable" # not using this just now
    fill_in "Stop level", with: 3
    fill_in "Warn level", with: 1
    click_on "Save"

    assert_current_path holiday_warn_levels_path
  end
end
