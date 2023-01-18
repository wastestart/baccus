require "test_helper"

class AdjustmentReasonsControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  setup do
    @adjustment_reason = adjustment_reasons(:one)
    @bob = users(:bob)
    @sarah = users(:sarah)
  end

  test "should get index" do
    sign_in @bob
    get adjustment_reasons_path
    assert_response :success
  end

  test "should not get index" do
    get adjustment_reasons_path
    assert_redirected_to new_user_session_path
  end

  test "should not get index not admin" do
    sign_in @sarah
    get adjustment_reasons_path
    assert_redirected_to root_path
  end  
  
  test "should not get show even if not admin" do
    sign_in @sarah
    get adjustment_reason_path(@adjustment_reason)
    assert_response :success
  end  

  test "should get new" do
    sign_in @bob
    get new_adjustment_reason_path
    assert_response :success
  end

  test "should not get new" do
    get new_adjustment_reason_path
    assert_redirected_to new_user_session_path
  end  

  test "should create adjustment_reason" do
    sign_in @bob
    assert_difference("AdjustmentReason.count") do
      post adjustment_reasons_path, params: { adjustment_reason: { active: @adjustment_reason.active, adjustment_type_id: @adjustment_reason.adjustment_type_id, amount: @adjustment_reason.amount, description: "new description" } }
    end

    assert_redirected_to adjustment_reasons_path
  end

  test "should not create adjustment_reason" do
    sign_in @bob
    assert_no_difference("AdjustmentReason.count") do
      post adjustment_reasons_path, params: { adjustment_reason: { active: @adjustment_reason.active, adjustment_type_id: nil, amount: @adjustment_reason.amount, description: "new description" } }
    end

    assert_template :new
  end

  test "should not create adjustment_reason not admin" do
    sign_in @sarah
    assert_no_difference("AdjustmentReason.count") do
      post adjustment_reasons_path, params: { adjustment_reason: { active: @adjustment_reason.active, adjustment_type_id: @adjustment_reason.adjustment_type_id, amount: @adjustment_reason.amount, description: "new description" } }
    end

    assert_redirected_to root_path
  end  

  test "should get edit" do
    sign_in @bob    
    get edit_adjustment_reason_path(@adjustment_reason)
    assert_response :success
  end

  test "should update adjustment_reason" do
    sign_in @bob 
    old_active = @adjustment_reason.active
    patch adjustment_reason_path(@adjustment_reason), params: { adjustment_reason: { active: !@adjustment_reason.active, adjustment_type_id: @adjustment_reason.adjustment_type_id, amount: "32.23", description: "updated description" } }
    assert_redirected_to adjustment_reasons_path
    @adjustment_reason.reload
    assert_not_equal old_active, @adjustment_reason.active
    assert_equal "updated description", @adjustment_reason.description
    assert_equal 32.23, @adjustment_reason.amount
  end
end
