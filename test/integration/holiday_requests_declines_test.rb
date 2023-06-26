require "test_helper"

class HolidayRequestsDeclinesTest < ActionDispatch::IntegrationTest
  setup do
    @user = users(:sarah)
    @holiday_request = holiday_requests(:two) # pending
    @employee = @holiday_request.employee
    Flipper.enable :holiday_functionality
  end

  test "should decline holiday request from request page" do
    sign_in @user

    get holiday_requests_path
    assert_response :success
    assert_match "Decline", response.body

    get edit_holiday_requests_decline_path(@holiday_request)
    assert_response :success
    assert_match "Decline", response.body

    assert_difference "HolidayRequest.pending.count", -1 do
      assert_no_difference "PlannedAbsence.count" do
        patch holiday_requests_decline_path(@holiday_request), params: { holiday_request: { declined_notes: "Declined" } }
      end
    end

    assert_redirected_to holiday_requests_path
    follow_redirect!
    assert_no_match "Decline", response.body

    @holiday_request.reload
    assert_equal @holiday_request.holiday_request_status_id, HolidayRequestStatus::DECLINED
    assert @holiday_request.planned_absence.nil?
    assert_equal @holiday_request.declined_notes, "Declined"
    assert_equal @holiday_request.handled_by_id, @user.id
  end

  test "should decline holiday request from employee page" do
    sign_in @user

    get employee_path(@employee, {tab: "requests"})
    assert_response :success

    assert_difference "HolidayRequest.pending.count", -1 do
      assert_no_difference "PlannedAbsence.count" do
        get edit_holiday_requests_decline_path(@holiday_request, {employee_id: @employee.id})
        assert_response :success
        patch holiday_requests_decline_path(@holiday_request, {employee_id: @employee.id}), params: { holiday_request: { declined_notes: "Declined" } }
      end
    end

    assert_redirected_to employee_path(@employee, {tab: "requests"})

    @holiday_request.reload
    assert_equal @holiday_request.holiday_request_status_id, HolidayRequestStatus::DECLINED
    assert @holiday_request.planned_absence.nil?
    assert_equal @holiday_request.declined_notes, "Declined"
    assert_equal @holiday_request.handled_by_id, @user.id
  end
end
