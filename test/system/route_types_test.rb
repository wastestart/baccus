require "application_system_test_case"

class RouteTypesTest < ApplicationSystemTestCase
  setup do
    @route_type = route_types(:one)
    @user = users(:bob)
    sign_in @user    
  end

  test "visiting the index" do
    visit route_types_path
    assert_selector "h1", text: "Route Types"
  end

  test "should create route type" do
    visit route_types_path

    fill_in "Description", with: "new type"
    click_on "Create Route type"
  end

  test "should update Route type" do
    visit route_types_path
    click_on "MyString1", match: :first

    fill_in "Description", with: "new description", match: :first
    click_on "Update Route type"
  end
end
