require "test_helper"

class Employees::DetailsControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  setup do
    @sarah = users(:sarah)
    @employee = employees(:one)
  end

  test "should get index" do
    sign_in @sarah
    get employee_details_path(@employee)
    assert_response :success
  end

  test "should not get index" do
    get employee_details_path(@employee)
    assert_redirected_to new_user_session_path
  end  
end
