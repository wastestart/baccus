require "test_helper"

class EmployeesTest < ActionDispatch::IntegrationTest
  setup do
    @employee = employees(:one)
    @bob = users(:bob)
    @sarah = users(:sarah)
  end

  test "should create employee" do
    sign_in @bob

    get employees_path

    get new_employee_path

    assert_difference("Employee.count") do
      post employees_url, params: {employee: {active: @employee.active, agency: @employee.agency, email: @employee.email, employee_role_id: @employee.employee_role_id, name: "Tom Cruise", location_id: @employee.location_id, mobile_no: @employee.mobile_no, payroll_no: @employee.payroll_no, tel_no: @employee.tel_no, include_saturday_as_workday: true, work_no: "034034034", restricted_route_types: [route_types(:one).id]}}
    end

    assert_redirected_to employees_path

    employee = Employee.last
    assert_equal [route_types(:one).id], employee.restricted_route_types
  end

  test "should not create employee invalid name" do
    sign_in @bob

    get employees_path

    get new_employee_path

    assert_no_difference("Employee.count") do
      post employees_url, params: {employee: {active: @employee.active, agency: @employee.agency, email: @employee.email, employee_role_id: @employee.employee_role_id, name: nil, location_id: @employee.location_id, mobile_no: @employee.mobile_no, payroll_no: @employee.payroll_no, tel_no: @employee.tel_no, restricted_route_types: [route_types(:one).id]}}
    end

    assert_template :new
  end

  test "should not create employee" do
    assert_no_difference("Employee.count") do
      post employees_url, params: {employee: {active: @employee.active, agency: @employee.agency, email: @employee.email, employee_role_id: @employee.employee_role_id, name: "Tom Cruise", location_id: @employee.location_id, mobile_no: @employee.mobile_no, payroll_no: @employee.payroll_no, tel_no: @employee.tel_no}}
    end

    assert_redirected_to new_user_session_path
  end

  test "should update employee" do
    sign_in @sarah
    old_active = @employee.active
    old_agency = @employee.agency
    old_include_saturday_as_workday = @employee.include_saturday_as_workday
    old_timesheet_required = @employee.timesheet_required
    get employees_path

    edit_employee_path(@employee)

    patch employee_path(@employee), params: {employee: {monthly_bonus: 129.44, contract_holiday_days: 32, work_no: "0288248284", employment_start_date: Time.zone.today - 365.days, employment_end_date: Time.zone.today, default_hours: 7.5, include_saturday_as_workday: !@employee.include_saturday_as_workday, active: !@employee.active, agency: !@employee.agency, email: "new@example.com", employee_role_id: @employee.employee_role_id, name: "Tom Cruise", location_id: @employee.location_id, mobile_no: "new mobile", payroll_no: "new payroll", tel_no: "new tel", timesheet_required: !old_timesheet_required}}

    assert_redirected_to employee_path(@employee)

    @employee.reload
    assert_not_equal old_active, @employee.active
    assert_not_equal old_agency, @employee.agency
    assert_not_equal old_include_saturday_as_workday, @employee.include_saturday_as_workday
    assert_equal "new@example.com", @employee.email
    assert_equal "Tom Cruise", @employee.name
    assert_equal "new mobile", @employee.mobile_no
    assert_equal "new payroll", @employee.payroll_no
    assert_equal "new tel", @employee.tel_no
    assert_equal "0288248284", @employee.work_no
    assert_equal 7.5, @employee.default_hours
    assert_equal Time.zone.today - 365.days, @employee.employment_start_date
    assert_equal Time.zone.today, @employee.employment_end_date
    assert_equal 32, @employee.contract_holiday_days
    assert_equal 129.44, @employee.monthly_bonus
    assert_equal !old_timesheet_required, @employee.timesheet_required
  end
end
