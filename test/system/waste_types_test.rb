require "application_system_test_case"

class WasteTypesTest < ApplicationSystemTestCase
  setup do
    @waste_type = waste_types(:one)
  end

  test "visiting the index" do
    visit waste_types_url
    assert_selector "h1", text: "Waste types"
  end

  test "should create waste type" do
    visit waste_types_url
    click_on "New waste type"

    check "Active" if @waste_type.active
    fill_in "Description", with: @waste_type.description
    click_on "Create Waste type"

    assert_text "Waste type was successfully created"
    click_on "Back"
  end

  test "should update Waste type" do
    visit waste_type_url(@waste_type)
    click_on "Edit this waste type", match: :first

    check "Active" if @waste_type.active
    fill_in "Description", with: @waste_type.description
    click_on "Update Waste type"

    assert_text "Waste type was successfully updated"
    click_on "Back"
  end

  test "should destroy Waste type" do
    visit waste_type_url(@waste_type)
    click_on "Destroy this waste type", match: :first

    assert_text "Waste type was successfully destroyed"
  end
end
