require "application_system_test_case"

class VehiclesTest < ApplicationSystemTestCase
  setup do
    @vehicle = vehicles(:one)
    @user = users(:bob)
    sign_in @user        
  end

  test "visiting the index" do
    visit vehicles_path
    assert_selector "h1", text: "Vehicles"
  end

  test "should create vehicle" do
    visit vehicles_path
    click_on "New"

    check "Active" if @vehicle.active
    check "Hired" if @vehicle.hired
    select "MyString1", from: "Default Location"
    fill_in "Notes", with: @vehicle.notes
    fill_in "Registration No.", with: "NewREGY"
    click_on "Save"

    assert_current_path vehicles_path
  end

  test "should update Vehicle" do
    visit vehicles_path
    click_on "Edit", match: :first

    fill_in "Notes", with: "new notes"
    click_on "Save"

    assert_current_path vehicles_path
  end
end
