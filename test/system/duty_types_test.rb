require "application_system_test_case"

class DutyTypesTest < ApplicationSystemTestCase
  setup do
    @duty_type = duty_types(:one)
    @user = users(:bob)
    sign_in @user    
  end

  test "visiting the index" do
    visit duty_types_path
    assert_selector "h1", text: "Duties"
  end

  test "should create duty type" do
    visit duty_types_path
    click_on "New"

    check "Active" if @duty_type.active
    check "Authorised" if @duty_type.authorised
    check "Holiday entitlement"
    fill_in "Description", with: "New Duty Type"
    check "Working" if @duty_type.working
    check "Report missing adjustment"
    click_on "Save"

    assert_current_path duty_types_path
  end

  test "should update Duty type" do
    visit duty_types_path
    click_on "Edit", match: :first

    check "Active" if @duty_type.active
    check "Authorised" if @duty_type.authorised
    fill_in "Description", with: "Nice New Description"
    check "Working" if @duty_type.working

    click_on "Save"

    assert_current_path duty_types_path
  end
end
