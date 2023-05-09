require "application_system_test_case"

class LocationsTest < ApplicationSystemTestCase
  setup do
    @location = locations(:one)
    @user = users(:bob)
    sign_in @user    
  end

  test "visiting the index" do
    visit locations_path
    assert_selector "h1", text: "Locations"
  end

  test "should create location" do
    visit locations_path
    click_on "New"

    check "Active" if @location.active
    fill_in "Address", with: @location.address
    fill_in "Name", with: "Nice New Description"
    fill_in "Post Code", with: @location.post_code
    click_on "Save"

    assert_current_path locations_path
  end

  test "should update Location" do
    visit locations_path
    click_on "Edit", match: :first

    check "Active" if @location.active
    fill_in "Address", with: @location.address
    fill_in "Name", with: "Update Description"
    fill_in "Post Code", with: @location.post_code
    click_on "Save"

    assert_current_path locations_path
  end
end
