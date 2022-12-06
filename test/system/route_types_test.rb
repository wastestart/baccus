require "application_system_test_case"

class RouteTypesTest < ApplicationSystemTestCase
  setup do
    @route_type = route_types(:one)
  end

  test "visiting the index" do
    visit route_types_url
    assert_selector "h1", text: "Route types"
  end

  test "should create route type" do
    visit route_types_url
    click_on "New route type"

    check "Active" if @route_type.active
    fill_in "Description", with: @route_type.description
    click_on "Create Route type"

    assert_text "Route type was successfully created"
    click_on "Back"
  end

  test "should update Route type" do
    visit route_type_url(@route_type)
    click_on "Edit this route type", match: :first

    check "Active" if @route_type.active
    fill_in "Description", with: @route_type.description
    click_on "Update Route type"

    assert_text "Route type was successfully updated"
    click_on "Back"
  end

  test "should destroy Route type" do
    visit route_type_url(@route_type)
    click_on "Destroy this route type", match: :first

    assert_text "Route type was successfully destroyed"
  end
end
