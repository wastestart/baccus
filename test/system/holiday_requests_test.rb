require "application_system_test_case"

class HolidayRequestsTest < ApplicationSystemTestCase
  setup do
    @sarah = users(:sarah)
    @holiday_request = holiday_requests(:two)
    sign_in @sarah
    Flipper.enable :holiday_functionality
  end

  test "visiting the index" do
    visit holiday_requests_path
    assert_selector "h1", text: "Pending Holiday Requests"
  end

  test "should create holiday request" do
    visit holiday_requests_path
    click_on "New"

    select "leave", from: "Reason"
    check "holiday_request_start_half_day"
    check "holiday_request_end_half_day"
    # Find the SlimSelect dropdown element for employee
    select_element = find(".ss-single-selected")
    select_element.click
    option_element = find(".ss-option", text: "Trent Reznor")
    option_element.click
    fill_in "End", with: @holiday_request.end_date
    fill_in "Employee Notes", with: "I need a break"
    fill_in "Start", with: @holiday_request.start_date
    click_on "Save"

    assert_current_path holiday_requests_path
  end

  test "should update Holiday request" do
    visit holiday_requests_path
    click_on "Edit", match: :first


    fill_in "Employee Notes", with: "Updating these notes"
    check "holiday_request_start_half_day"
    check "holiday_request_end_half_day"
    fill_in "Supervisor Notes", with: "some hard notes"
    click_on "Save"

    assert_current_path holiday_requests_path
  end
end
