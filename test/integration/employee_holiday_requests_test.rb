require "test_helper"

class EmployeeHolidayRequestsTest < ActionDispatch::IntegrationTest
  def setup 
    @jessica = employees(:three) # no entitlement periods in the fixtures
    @sarah = users(:sarah)

    @holiday_request = holiday_requests(:two)
  end

  test "should create new holiday request" do
    sign_in @sarah

    get employee_path(@jessica, params: {tab: "requests"})
    assert_response :success

    get new_employee_holiday_request_path(@jessica)
    assert_response :success

    assert_difference 'HolidayRequest.count', 1 do
      post employee_holiday_requests_path(@jessica), params: { holiday_request: { start_date: Date.today, end_date: Date.today + 1.day, duty_type_id: duty_types(:one).id } }
    end
    assert_redirected_to employee_path(@jessica, params: {tab: "requests"})

    assert_equal 1, @jessica.holiday_requests.count

    holiday_request = @jessica.holiday_requests.first
    assert_equal Date.today, holiday_request.start_date
    assert_equal Date.today + 1.day, holiday_request.end_date
    assert_equal duty_types(:one).id, holiday_request.duty_type_id
    assert_equal HolidayRequestStatus::PENDING, holiday_request.holiday_request_status_id
  end

  test "should not create new holiday request with invalid dates" do
    sign_in @sarah

    get employee_path(@jessica, params: {tab: "requests"})
    assert_response :success

    get new_employee_holiday_request_path(@jessica)
    assert_response :success

    assert_no_difference 'HolidayRequest.count' do
      post employee_holiday_requests_path(@jessica), params: { holiday_request: { start_date: Date.today, end_date: Date.today - 1.day, duty_type_id: duty_types(:one).id } }
    end
    assert_response :unprocessable_entity
    assert_template :new
  end

  test "should update holiday request" do
    sign_in @sarah

    get employee_path(@holiday_request.employee, params: {tab: "requests"})
    assert_response :success

    get edit_employee_holiday_request_path(@holiday_request.employee, @holiday_request)
    assert_response :success

    patch employee_holiday_request_path(@holiday_request.employee, @holiday_request), params: { holiday_request: { start_date: Date.today, end_date: Date.today + 1.day, duty_type_id: duty_types(:one).id } }
    assert_redirected_to employee_path(@holiday_request.employee, params: {tab: "requests"})

    @holiday_request.reload
    assert_equal Date.today, @holiday_request.start_date
    assert_equal Date.today + 1.day, @holiday_request.end_date
    assert_equal duty_types(:one).id, @holiday_request.duty_type_id
    assert_equal HolidayRequestStatus::PENDING, @holiday_request.holiday_request_status_id
  end
end
