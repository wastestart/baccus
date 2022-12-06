require "test_helper"

class WasteTypesControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  def setup
    @bob = users(:bob)
    @sarah = users(:sarah)
    @waste_type = waste_types(:one)
  end

  test "should not get index - not logged on" do
    get waste_types_path
    assert_redirected_to new_user_session_path
  end

  test "should not get index - not admin" do
    sign_in @sarah
    get waste_types_path
    assert_redirected_to root_path
  end

  test "should get index" do
    sign_in @bob
    get waste_types_path
    assert :success
  end

  test "should not create waste_type - not signed in" do
    assert_no_difference("WasteType.count") do
      post waste_types_path(format: :turbo_stream), params: { waste_type: { description: "Netherlands" } }
    end

    assert_response :unauthorized
  end

  test "should create waste_type" do
    sign_in @bob
    assert_difference("WasteType.count", +1) do
      post waste_types_path(format: :turbo_stream), params: { waste_type: { description: "Netherlands" } }
    end

    assert_response :success
  end

  test "should not create waste_type" do
    sign_in @bob
    assert_no_difference("WasteType.count") do
      post waste_types_path(format: :turbo_stream), params: { waste_type: { description: nil } }
    end
    assert_response :success
  end  

  test "should get edit" do
    sign_in @bob
    get edit_waste_type_path(@waste_type)
    assert_response :success
  end

  test "should update waste_type" do
    sign_in @bob
    assert_no_difference("WasteType.count") do
      patch waste_type_url(@waste_type, format: :turbo_stream), params: { waste_type: { description: "new description" } }
    end
    assert_response :success
    @waste_type.reload
    assert_equal "new description", @waste_type.description
  end

  test "should not update waste_type" do
    sign_in @bob
    patch waste_type_url(@waste_type, format: :turbo_stream), params: { waste_type: { description: nil } }
    assert_response :success
    @waste_type.reload
    assert_not_nil @waste_type.description
  end 
end
