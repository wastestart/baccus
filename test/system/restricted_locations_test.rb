require "application_system_test_case"

class RestrictedLocationsTest < ApplicationSystemTestCase
  setup do
    @sarah = users(:sarah)
    @bob = users(:bob)
    sign_in @bob
  end

  test "should update the user's restricted locations" do
    visit users_path

    assert_selector "h1", text: "User Management"

    click_on "Options", match: :first

    click_on "Restrict Locations", match: :first

    assert_selector "h3", text: "Restrict this user to following locations"

    check "MyString1"
    check "MyString2"

    click_button "Save"

    assert_current_path users_path

    assert_selector "h1", text: "User Management"

    assert_selector "td", text: "MyString1, MyString2"
  end
end
