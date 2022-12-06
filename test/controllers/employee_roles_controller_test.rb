require "test_helper"

class EmployeeRolesControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  def setup
    @bob = users(:bob)
    @sarah = users(:sarah)
    @employee_role = employee_roles(:one)
  end

  test "should not get index - not logged on" do
    get employee_roles_path
    assert_redirected_to new_user_session_path
  end

  test "should not get index - not admin" do
    sign_in @sarah
    get employee_roles_path
    assert_redirected_to root_path
  end

  test "should get index" do
    sign_in @bob
    get employee_roles_path
    assert :success
  end

  test "should not create employee_role - not signed in" do
    assert_no_difference("EmployeeRole.count") do
      post employee_roles_path(format: :turbo_stream), params: { employee_role: { description: "Netherlands" } }
    end

    assert_response :unauthorized
  end

  test "should create employee_role" do
    sign_in @bob
    assert_difference("EmployeeRole.count", +1) do
      post employee_roles_path(format: :turbo_stream), params: { employee_role: { description: "Netherlands" } }
    end

    assert_response :success
  end

  test "should not create employee_role" do
    sign_in @bob
    assert_no_difference("EmployeeRole.count") do
      post employee_roles_path(format: :turbo_stream), params: { employee_role: { description: nil } }
    end
    assert_response :success
  end  

  test "should get edit" do
    sign_in @bob
    get edit_employee_role_path(@employee_role)
    assert_response :success
  end

  test "should update employee_role" do
    sign_in @bob
    assert_no_difference("EmployeeRole.count") do
      patch employee_role_url(@employee_role, format: :turbo_stream), params: { employee_role: { description: "new description" } }
    end
    assert_response :success
    @employee_role.reload
    assert_equal "new description", @employee_role.description
  end

  test "should not update employee_role" do
    sign_in @bob
    patch employee_role_url(@employee_role, format: :turbo_stream), params: { employee_role: { description: nil } }
    assert_response :success
    @employee_role.reload
    assert_not_nil @employee_role.description
  end 
end
