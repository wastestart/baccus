require "test_helper"

class HolidayRequestsTest < ActionDispatch::IntegrationTest

  def setup
    @sarah = users(:sarah)
    @holiday_request = holiday_requests(:two)
    Flipper.enable :holiday_functionality
  end

  test "should create holiday_request" do
    sign_in @sarah

    get holiday_requests_path
    assert_response :success

    get new_holiday_request_path
    assert_response :success

    assert_difference("HolidayRequest.count") do
      post holiday_requests_path, params: { holiday_request: { declined_notes: @holiday_request.declined_notes, duty_type_id: @holiday_request.duty_type_id, employee_id: @holiday_request.employee_id, employee_notes: @holiday_request.employee_notes, end_date: @holiday_request.end_date, end_half_day: @holiday_request.end_half_day, start_date: @holiday_request.start_date, start_half_day: @holiday_request.start_half_day, supervisor_notes: @holiday_request.supervisor_notes } }
    end

    assert_redirected_to holiday_requests_path
    assert_equal HolidayRequest.last.holiday_request_status_id, 1, "Holiday request status should be 'Pending'"
  end

  test "should update holiday_request" do
    sign_in @sarah

    get holiday_requests_path
    assert_response :success

    get edit_holiday_request_path(@holiday_request)

    old_start_half_day = @holiday_request.start_half_day
    old_end_half_day = @holiday_request.end_half_day

    patch holiday_request_path(@holiday_request), params: { holiday_request: { declined_notes: "new declined notes", duty_type_id: @holiday_request.duty_type_id , employee_notes: "new employee notes", end_date: Time.zone.today + 5.days, end_half_day: !old_end_half_day, start_date: Time.zone.today, start_half_day: !old_start_half_day, supervisor_notes: "new supervisor notes" } }
    assert_redirected_to holiday_requests_path

    @holiday_request.reload
    assert_equal "new declined notes", @holiday_request.declined_notes
    assert_equal "new employee notes", @holiday_request.employee_notes
    assert_equal Time.zone.today + 5.days, @holiday_request.end_date
    assert_equal !old_end_half_day, @holiday_request.end_half_day
    assert_equal Time.zone.today, @holiday_request.start_date
    assert_equal !old_start_half_day, @holiday_request.start_half_day
    assert_equal "new supervisor notes", @holiday_request.supervisor_notes
  end
end
