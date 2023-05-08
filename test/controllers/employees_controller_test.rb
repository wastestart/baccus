require "test_helper"

class EmployeesControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  setup do
    @employee = employees(:one)
    @bob = users(:bob)
    @sarah = users(:sarah)
  end

  test "should get index" do
    sign_in @sarah
    get employees_path
    assert_response :success
  end

  test "should not get index" do
    get employees_path
    assert_redirected_to new_user_session_path
  end  

  test "should get new" do
    sign_in @sarah
    get new_employee_path
    assert_response :success
  end

  test "should not get new" do
    get new_employee_path
    assert_redirected_to new_user_session_path
  end

  test "should create employee" do
    sign_in @bob
    assert_difference("Employee.count") do
      post employees_url, params: { employee: { active: @employee.active, agency: @employee.agency, email: @employee.email, employee_role_id: @employee.employee_role_id, name: "Tom Cruise", location_id: @employee.location_id, mobile_no: @employee.mobile_no, payroll_no: @employee.payroll_no, tel_no: @employee.tel_no, include_saturday_as_workday: true, work_no: "034034034" } }
    end

    assert_redirected_to employees_path
  end

  test "should not create employee invalid name" do
    sign_in @bob
    assert_no_difference("Employee.count") do
      post employees_url, params: { employee: { active: @employee.active, agency: @employee.agency, email: @employee.email, employee_role_id: @employee.employee_role_id, name: nil, location_id: @employee.location_id, mobile_no: @employee.mobile_no, payroll_no: @employee.payroll_no, tel_no: @employee.tel_no } }
    end

    assert_template :new
  end

  test "should not create employee" do
    assert_no_difference("Employee.count") do
      post employees_url, params: { employee: { active: @employee.active, agency: @employee.agency, email: @employee.email, employee_role_id: @employee.employee_role_id, name: "Tom Cruise", location_id: @employee.location_id, mobile_no: @employee.mobile_no, payroll_no: @employee.payroll_no, tel_no: @employee.tel_no } }
    end

    assert_redirected_to new_user_session_path
  end  

  test "should show employee" do
    sign_in @sarah
    get employee_path(@employee)
    assert_response :success
  end

  test "should not show employee" do
    get employee_path(@employee)
    assert_redirected_to new_user_session_path
  end

  test "should get edit" do
    sign_in @sarah
    get edit_employee_path(@employee)
    assert_response :success
  end

  test "should update employee" do
    sign_in @sarah
    old_active = @employee.active
    old_agency = @employee.agency
    old_include_saturday_as_workday = @employee.include_saturday_as_workday
    patch employee_path(@employee), params: { employee: {work_no: "0288248284", default_hours: 7.5, include_saturday_as_workday: !@employee.include_saturday_as_workday, active: !@employee.active, agency: !@employee.agency, email: "new@example.com", employee_role_id: @employee.employee_role_id, name: "Tom Cruise", location_id: @employee.location_id, mobile_no: "new mobile", payroll_no: "new payroll", tel_no: "new tel" } }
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
  end
end
