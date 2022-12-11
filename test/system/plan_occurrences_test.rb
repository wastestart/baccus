require "application_system_test_case"

class PlanOccurrencesTest < ApplicationSystemTestCase
  setup do
    @plan_occurrence = plan_occurrences(:one)
  end

  test "visiting the index" do
    visit plan_occurrences_url
    assert_selector "h1", text: "Plan occurrences"
  end

  test "should create plan occurrence" do
    visit plan_occurrences_url
    click_on "New plan occurrence"

    check "Active" if @plan_occurrence.active
    check "Adhoc" if @plan_occurrence.adhoc
    fill_in "Date", with: @plan_occurrence.date
    fill_in "Driver", with: @plan_occurrence.driver_id
    fill_in "Helper a", with: @plan_occurrence.helper_a_id
    fill_in "Helper b", with: @plan_occurrence.helper_b_id
    fill_in "Helper c", with: @plan_occurrence.helper_c_id
    fill_in "Name", with: @plan_occurrence.name
    fill_in "Notes", with: @plan_occurrence.notes
    fill_in "Plan", with: @plan_occurrence.plan_id
    fill_in "Vehicle", with: @plan_occurrence.vehicle_id
    click_on "Create Plan occurrence"

    assert_text "Plan occurrence was successfully created"
    click_on "Back"
  end

  test "should update Plan occurrence" do
    visit plan_occurrence_url(@plan_occurrence)
    click_on "Edit this plan occurrence", match: :first

    check "Active" if @plan_occurrence.active
    check "Adhoc" if @plan_occurrence.adhoc
    fill_in "Date", with: @plan_occurrence.date
    fill_in "Driver", with: @plan_occurrence.driver_id
    fill_in "Helper a", with: @plan_occurrence.helper_a_id
    fill_in "Helper b", with: @plan_occurrence.helper_b_id
    fill_in "Helper c", with: @plan_occurrence.helper_c_id
    fill_in "Name", with: @plan_occurrence.name
    fill_in "Notes", with: @plan_occurrence.notes
    fill_in "Plan", with: @plan_occurrence.plan_id
    fill_in "Vehicle", with: @plan_occurrence.vehicle_id
    click_on "Update Plan occurrence"

    assert_text "Plan occurrence was successfully updated"
    click_on "Back"
  end

  test "should destroy Plan occurrence" do
    visit plan_occurrence_url(@plan_occurrence)
    click_on "Destroy this plan occurrence", match: :first

    assert_text "Plan occurrence was successfully destroyed"
  end
end
