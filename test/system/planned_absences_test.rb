require "application_system_test_case"

class PlannedAbsencesTest < ApplicationSystemTestCase
  setup do
    @planned_absence = planned_absences(:one)
  end

  test "visiting the index" do
    visit planned_absences_url
    assert_selector "h1", text: "Planned absences"
  end

  test "should create planned absence" do
    visit planned_absences_url
    click_on "New planned absence"

    fill_in "Duty type", with: @planned_absence.duty_type_id
    fill_in "Employee", with: @planned_absence.employee_id
    fill_in "End", with: @planned_absence.end
    fill_in "Notes", with: @planned_absence.notes
    fill_in "Start", with: @planned_absence.start
    click_on "Create Planned absence"

    assert_text "Planned absence was successfully created"
    click_on "Back"
  end

  test "should update Planned absence" do
    visit planned_absence_url(@planned_absence)
    click_on "Edit this planned absence", match: :first

    fill_in "Duty type", with: @planned_absence.duty_type_id
    fill_in "Employee", with: @planned_absence.employee_id
    fill_in "End", with: @planned_absence.end
    fill_in "Notes", with: @planned_absence.notes
    fill_in "Start", with: @planned_absence.start
    click_on "Update Planned absence"

    assert_text "Planned absence was successfully updated"
    click_on "Back"
  end

  test "should destroy Planned absence" do
    visit planned_absence_url(@planned_absence)
    click_on "Destroy this planned absence", match: :first

    assert_text "Planned absence was successfully destroyed"
  end
end
