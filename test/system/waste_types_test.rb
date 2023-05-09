require "application_system_test_case"

class WasteTypesTest < ApplicationSystemTestCase
  setup do
    @waste_type = waste_types(:one)
    @user = users(:bob)
    sign_in @user    
  end

  test "visiting the index" do
    visit waste_types_path
    assert_selector "h1", text: "Waste Types"
  end

  test "should create waste type" do
    visit waste_types_path

    fill_in "Description", with: "new type"
    click_on "Create Waste type"
  end

  test "should update Waste type" do
    visit waste_types_path
    click_on "MyString1", match: :first

    fill_in "Description", with: "new description", match: :first
    click_on "Update Waste type"
  end
end
