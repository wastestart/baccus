require "application_system_test_case"

class HolidayRequestsApproveDeclinesTest < ApplicationSystemTestCase
  setup do
    @holiday_request = holiday_requests(:two) # pending
    @employee = @holiday_request.employee
    @user = users(:sarah)
    sign_in @user
    Flipper.enable :holiday_functionality
  end

  test "should decline holiday request from request page" do
    visit holiday_requests_path
    assert_selector "h1", text: "Pending Holiday Requests"

    click_on "Decline", match: :first
    assert_selector "h3", text: "Decline this Request"
    fill_in "holiday_request_declined_notes", with: "Declined"
    click_on "modal_decline_button"

    assert_current_path holiday_requests_path
    assert_selector "h1", text: "Pending Holiday Requests"
    assert_no_selector "Decline"
  end

  test "should approve holiday request from request page" do
    visit holiday_requests_path
    assert_selector "h1", text: "Pending Holiday Requests"

    click_on "Approve", match: :first
    assert_selector "h3", text: "Approve this Request"
    click_on "modal_approve_button"

    assert_current_path holiday_requests_path
    assert_selector "h1", text: "Pending Holiday Requests"
    assert_no_selector "Approve"
  end

  test "should decline holiday request from employee page" do
    visit employee_path(@employee, {tab: "requests"})
    assert_selector "span", text: "Pending"

    click_on "decline_button", match: :first
    assert_selector "h3", text: "Decline this Request"
    fill_in "holiday_request_declined_notes", with: "Declined"
    click_on "modal_decline_button"

    assert_current_path employee_path(@employee, {tab: "requests"})
    assert_selector "span", text: "Declined"
    assert_no_selector "Decline"
  end

  test "should approve holiday request from employee page" do
    visit employee_path(@employee, {tab: "requests"})
    assert_selector "span", text: "Pending"

    click_on "Approve", match: :first
    assert_selector "h3", text: "Approve this Request"
    click_on "modal_approve_button"

    assert_current_path employee_path(@employee, {tab: "requests"})
    assert_selector "span", text: "Approved"
    assert_no_selector "Approve"
  end
end
