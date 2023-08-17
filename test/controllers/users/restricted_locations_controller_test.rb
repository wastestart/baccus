require "test_helper"

class Users::RestrictedLocationsControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  def setup
    @bob = users(:bob)
    @sarah = users(:sarah)
  end

  test "should get edit" do
    sign_in @bob
    get edit_user_restricted_locations_path(@sarah)
    assert_response :success
  end

  test "should not get edit - not admin" do
    sign_in @sarah
    get edit_user_restricted_locations_path(@bob)
    assert_redirected_to root_path
  end
end
