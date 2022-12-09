require "application_system_test_case"

class PlansTest < ApplicationSystemTestCase
  setup do
    @plan = plans(:one)
  end

  test "visiting the index" do
    visit plans_url
    assert_selector "h1", text: "Plans"
  end

  test "should create plan" do
    visit plans_url
    click_on "New plan"

    check "Active" if @plan.active
    fill_in "Driver", with: @plan.driver_id
    fill_in "End", with: @plan.end
    fill_in "Frequency type", with: @plan.frequency_type_id
    fill_in "Helper a", with: @plan.helper_a_id
    fill_in "Helper b", with: @plan.helper_b_id
    fill_in "Helper c", with: @plan.helper_c_id
    fill_in "Location", with: @plan.location_id
    fill_in "Name", with: @plan.name
    fill_in "Route type", with: @plan.route_type_id
    fill_in "Start", with: @plan.start
    fill_in "Vehicle", with: @plan.vehicle_id
    fill_in "Waste type", with: @plan.waste_type_id
    click_on "Create Plan"

    assert_text "Plan was successfully created"
    click_on "Back"
  end

  test "should update Plan" do
    visit plan_url(@plan)
    click_on "Edit this plan", match: :first

    check "Active" if @plan.active
    fill_in "Driver", with: @plan.driver_id
    fill_in "End", with: @plan.end
    fill_in "Frequency type", with: @plan.frequency_type_id
    fill_in "Helper a", with: @plan.helper_a_id
    fill_in "Helper b", with: @plan.helper_b_id
    fill_in "Helper c", with: @plan.helper_c_id
    fill_in "Location", with: @plan.location_id
    fill_in "Name", with: @plan.name
    fill_in "Route type", with: @plan.route_type_id
    fill_in "Start", with: @plan.start
    fill_in "Vehicle", with: @plan.vehicle_id
    fill_in "Waste type", with: @plan.waste_type_id
    click_on "Update Plan"

    assert_text "Plan was successfully updated"
    click_on "Back"
  end

  test "should destroy Plan" do
    visit plan_url(@plan)
    click_on "Destroy this plan", match: :first

    assert_text "Plan was successfully destroyed"
  end
end
