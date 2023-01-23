require "test_helper"

class UsersControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  setup do
    @bob = users(:bob)
    @sarah = users(:sarah)
  end 

  test "should get index" do
    sign_in @bob
    get users_path
    assert_response :success
  end

  test "should not get index - not signed in" do
    get users_path
    assert_response :redirect
  end

  test "should not get index - not admin" do
    sign_in @sarah
    get users_path
    assert_response :redirect
  end
end
