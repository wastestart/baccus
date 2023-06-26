require "application_system_test_case"

class PlannedAbsencesTest < ApplicationSystemTestCase
  setup do
    @planned_absence = planned_absences(:one)
    @user = users(:bob)
    sign_in @user
    PublicHoliday.create(date: Time.zone.today, description: "Super Mario Day", active: true)    
  end

  test "visiting the index" do
    visit planned_absences_path
    assert_selector "h1", text: "Absences"
  end

  test "should create planned absence" do
    visit planned_absences_path
    click_on "New"

    select "Sick", from: "Reason"
    check "planned_absence_start_half_day"
    check "planned_absence_end_half_day"
    # Find the SlimSelect dropdown element for employee
    select_element = find(".ss-single-selected")
    select_element.click
    option_element = find(".ss-option", text: "Trent Reznor")
    option_element.click
    fill_in "End", with: @planned_absence.end_date
    fill_in "Notes", with: @planned_absence.notes
    fill_in "Start", with: @planned_absence.start_date

    click_on "Save"

    assert_current_path planned_absences_path
  end


  test "should create planned absence from calendar" do
    visit calendar_planned_absences_path
    assert_selector "span", text: "Super Mario Day"
    click_on "New"

    select "Sick", from: "Reason"
    # Find the SlimSelect dropdown element for employee
    select_element = find(".ss-single-selected")
    select_element.click
    option_element = find(".ss-option", text: "Trent Reznor")
    option_element.click
    fill_in "End", with: @planned_absence.end_date
    fill_in "Notes", with: @planned_absence.notes
    fill_in "Start", with: @planned_absence.start_date
    click_on "Save"

    assert_current_path planned_absences_path
  end  

  test "should update Planned absence" do
    visit planned_absences_path
    click_on "Edit", match: :first

    select "leave", from: "Reason"
    fill_in "End", with: @planned_absence.end_date + 5.days
    fill_in "Notes", with: @planned_absence.notes
    fill_in "Start", with: @planned_absence.start_date + 1.days
    click_on "Save"

    assert_current_path planned_absences_path
  end
end
