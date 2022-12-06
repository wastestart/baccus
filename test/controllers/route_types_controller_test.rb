require "test_helper"

class RouteTypesControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  def setup
    @bob = users(:bob)
    @sarah = users(:sarah)
    @route_type = route_types(:one)
  end

  test "should not get index - not logged on" do
    get route_types_path
    assert_redirected_to new_user_session_path
  end

  test "should not get index - not admin" do
    sign_in @sarah
    get route_types_path
    assert_redirected_to root_path
  end

  test "should get index" do
    sign_in @bob
    get route_types_path
    assert :success
  end

  test "should not create route_type - not signed in" do
    assert_no_difference("RouteType.count") do
      post route_types_path(format: :turbo_stream), params: { route_type: { description: "Netherlands" } }
    end

    assert_response :unauthorized
  end

  test "should create route_type" do
    sign_in @bob
    assert_difference("RouteType.count", +1) do
      post route_types_path(format: :turbo_stream), params: { route_type: { description: "Netherlands" } }
    end

    assert_response :success
  end

  test "should not create route_type" do
    sign_in @bob
    assert_no_difference("RouteType.count") do
      post route_types_path(format: :turbo_stream), params: { route_type: { description: nil } }
    end
    assert_response :success
  end  

  test "should get edit" do
    sign_in @bob
    get edit_route_type_path(@route_type)
    assert_response :success
  end

  test "should update route_type" do
    sign_in @bob
    assert_no_difference("RouteType.count") do
      patch route_type_url(@route_type, format: :turbo_stream), params: { route_type: { description: "new description" } }
    end
    assert_response :success
    @route_type.reload
    assert_equal "new description", @route_type.description
  end

  test "should not update route_type" do
    sign_in @bob
    patch route_type_url(@route_type, format: :turbo_stream), params: { route_type: { description: nil } }
    assert_response :success
    @route_type.reload
    assert_not_nil @route_type.description
  end 
end
