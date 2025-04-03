require "test_helper"

class ShownRostersControllerTest < ActionDispatch::IntegrationTest
  setup do
    @bob = users(:bob)
    sign_in @bob
    @redirect = "weekly"
  end

  test "should get index" do
    get shown_rosters_path(redirect: @redirect)
    assert_response :success

    rosters = assigns(:rosters)
    assert_equal 1, rosters.count
  end
end
