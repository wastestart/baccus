require "test_helper"

class DutyTypesControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  setup do
    @duty_type = duty_types(:one)
    @bob = users(:bob)
    @sarah = users(:sarah)
  end

  test "should get index" do
    sign_in @bob
    get duty_types_path
    assert_response :success
  end

  test "should not get index" do
    get duty_types_path
    assert_redirected_to new_user_session_path
  end

  test "should not get index not admin" do
    sign_in @sarah
    get duty_types_path
    assert_redirected_to root_path
  end

  test "should get new" do
    sign_in @bob
    get new_duty_type_path
    assert_response :success
  end
  
  test "should not get edit" do
    get edit_duty_type_path(@duty_type)
    assert_redirected_to new_user_session_path
  end

  test "should get edit" do
    sign_in @bob
    get edit_duty_type_path(@duty_type)
    assert_response :success
  end
end
