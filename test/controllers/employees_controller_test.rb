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

end
