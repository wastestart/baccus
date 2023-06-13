require "application_system_test_case"

class EmployeeHolidayRequestsTest < ApplicationSystemTestCase
  setup do
    @employee = employees(:three) 
    @holiday_request = holiday_requests(:two)
    @user = users(:bob)

    sign_in @user
    Flipper.enable :holiday_functionality
  end

  test "should visit employee holiday requests index" do
    visit employee_path(@holiday_request.employee, tab: "requests")
    assert_selector "a", text: "Holiday Requests"
    assert_selector "span", text: "Pending"
  end

  test "should create new holiday request" do
    visit employee_path(@employee, tab: "requests")
    click_on "New"

    assert_selector "h3", text: "Create a new holiday request"

    fill_in "Start Date", with: Date.today
    fill_in "End Date", with: Date.today + 1.day
    select duty_types(:three).description, from: "Reason"
    click_on "Save"

    assert_current_path employee_path(@employee, tab: "requests")
    assert_selector "a", text: "Holiday Requests"
    assert_selector "span", text: "Pending"
  end

  test "should not create new holiday request with invalid dates" do
    visit employee_path(@employee, tab: "requests")
    click_on "New"

    assert_selector "h3", text: "Create a new holiday request"

    fill_in "Start Date", with: Date.today
    fill_in "End Date", with: Date.today - 1.day
    select duty_types(:three).description, from: "Reason"
    click_on "Save"

    assert_selector "h3", text: "Create a new holiday request"
    assert_selector "li", text: "End date must be after the start date"
  end

  test "should update a holiday request" do
    visit employee_path(@holiday_request.employee, tab: "requests")
    click_on "Edit"

    assert_selector "h3", text: "Modify this request"

    fill_in "Start Date", with: Date.today
    fill_in "End Date", with: Date.today + 1.day
    select duty_types(:three).description, from: "Reason"
    click_on "Save"

    assert_current_path employee_path(@holiday_request.employee, tab: "requests")
    assert_selector "a", text: "Holiday Requests"
    assert_selector "span", text: "Pending"
  end
end
