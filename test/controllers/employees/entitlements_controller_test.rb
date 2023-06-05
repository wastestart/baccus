require "test_helper"

class Employees::EntitlementsControllerTest < ActionDispatch::IntegrationTest

  def setup
    @employee = employees(:one)
    @sarah = users(:sarah)
  end

  test "should get index" do
    sign_in @sarah
    get employee_entitlements_path(@employee)
    assert_response :success
  end

  test "should not get index" do
    get employee_entitlements_path(@employee)
    assert_redirected_to new_user_session_path
  end  

  test "should get edit" do
    sign_in @sarah
    get edit_employee_entitlement_path(@employee)
    assert_response :success
  end
end
