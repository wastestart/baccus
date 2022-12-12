require "application_system_test_case"

class SchedulesTest < ApplicationSystemTestCase
  setup do
    @schedule = schedules(:one)
  end

  test "visiting the index" do
    visit schedules_url
    assert_selector "h1", text: "Schedules"
  end

  test "should create schedule" do
    visit schedules_url
    click_on "New schedule"

    check "Active" if @schedule.active
    check "Adhoc" if @schedule.adhoc
    fill_in "Date", with: @schedule.date
    fill_in "Driver", with: @schedule.driver_id
    fill_in "Helper a", with: @schedule.helper_a_id
    fill_in "Helper b", with: @schedule.helper_b_id
    fill_in "Helper c", with: @schedule.helper_c_id
    fill_in "Name", with: @schedule.name
    fill_in "Notes", with: @schedule.notes
    fill_in "Plan modification reason", with: @schedule.plan_modification_reason_id
    fill_in "Plan occurrence", with: @schedule.plan_occurrence_id
    fill_in "Vehicle", with: @schedule.vehicle_id
    click_on "Create Schedule"

    assert_text "Schedule was successfully created"
    click_on "Back"
  end

  test "should update Schedule" do
    visit schedule_url(@schedule)
    click_on "Edit this schedule", match: :first

    check "Active" if @schedule.active
    check "Adhoc" if @schedule.adhoc
    fill_in "Date", with: @schedule.date
    fill_in "Driver", with: @schedule.driver_id
    fill_in "Helper a", with: @schedule.helper_a_id
    fill_in "Helper b", with: @schedule.helper_b_id
    fill_in "Helper c", with: @schedule.helper_c_id
    fill_in "Name", with: @schedule.name
    fill_in "Notes", with: @schedule.notes
    fill_in "Plan modification reason", with: @schedule.plan_modification_reason_id
    fill_in "Plan occurrence", with: @schedule.plan_occurrence_id
    fill_in "Vehicle", with: @schedule.vehicle_id
    click_on "Update Schedule"

    assert_text "Schedule was successfully updated"
    click_on "Back"
  end

  test "should destroy Schedule" do
    visit schedule_url(@schedule)
    click_on "Destroy this schedule", match: :first

    assert_text "Schedule was successfully destroyed"
  end
end
