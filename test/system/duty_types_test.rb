require "application_system_test_case"

class DutyTypesTest < ApplicationSystemTestCase
  setup do
    @duty_type = duty_types(:one)
  end

  test "visiting the index" do
    visit duty_types_url
    assert_selector "h1", text: "Duty types"
  end

  test "should create duty type" do
    visit duty_types_url
    click_on "New duty type"

    check "Active" if @duty_type.active
    check "Authorised" if @duty_type.authorised
    fill_in "Description", with: @duty_type.description
    check "Working" if @duty_type.working
    click_on "Create Duty type"

    assert_text "Duty type was successfully created"
    click_on "Back"
  end

  test "should update Duty type" do
    visit duty_type_url(@duty_type)
    click_on "Edit this duty type", match: :first

    check "Active" if @duty_type.active
    check "Authorised" if @duty_type.authorised
    fill_in "Description", with: @duty_type.description
    check "Working" if @duty_type.working
    click_on "Update Duty type"

    assert_text "Duty type was successfully updated"
    click_on "Back"
  end

  test "should destroy Duty type" do
    visit duty_type_url(@duty_type)
    click_on "Destroy this duty type", match: :first

    assert_text "Duty type was successfully destroyed"
  end
end
