require "test_helper"

class HolidayRequestsApprovesTest < ActionDispatch::IntegrationTest
  setup do
    @user = users(:sarah)
    @holiday_request = holiday_requests(:two) # pending
    @employee = @holiday_request.employee
    Flipper.enable :holiday_functionality
  end

  test "should approve holiday request from request page" do
    sign_in @user

    get holiday_requests_path

    assert_match "Approve", response.body

    get edit_holiday_requests_approfe_path(@holiday_request)
    assert_response :success

    assert_match "Approve", response.body

    assert_difference "HolidayRequest.pending.count", -1 do
      assert_difference "PlannedAbsence.count", 1 do
        patch holiday_requests_approfe_path(@holiday_request)
      end
    end

    assert_redirected_to holiday_requests_path
    follow_redirect!
    assert_no_match "Approve", response.body

    @holiday_request.reload
    assert_equal @holiday_request.holiday_request_status_id, HolidayRequestStatus::APPROVED
    assert_not @holiday_request.planned_absence.nil?
    assert_equal @holiday_request.handled_by_id, @user.id
  end
    
  test "should approve holiday request from employee page" do
    sign_in @user

    get employee_path(@employee, {tab: "requests"})
    assert_response :success
    # we can't assert match as the content is lazy loaded

    assert_difference "HolidayRequest.pending.count", -1 do
      assert_difference "PlannedAbsence.count", 1 do
        get edit_holiday_requests_approfe_path(@holiday_request, {employee_id: @employee.id})
        assert_response :success
        patch holiday_requests_approfe_path(@holiday_request, {employee_id: @employee.id})
      end
    end

    assert_redirected_to employee_path(@employee, {tab: "requests"})
    # we can't assert match as the content is lazy loaded

    @holiday_request.reload
    assert_equal @holiday_request.holiday_request_status_id, HolidayRequestStatus::APPROVED
    assert_not @holiday_request.planned_absence.nil?
    assert_equal @holiday_request.handled_by_id, @user.id
  end
end
