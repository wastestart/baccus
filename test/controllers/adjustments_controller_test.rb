require "test_helper"

class AdjustmentsControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  setup do
    @adjustment = adjustments(:one)
    @sarah = users(:sarah)
  end

  test "should get index" do
    sign_in @sarah
    get adjustments_path
    assert_response :success
  end

  test "should not get index" do
    get adjustments_path
    assert_redirected_to new_user_session_path
  end

  test "should get new" do
    sign_in @sarah
    get new_adjustment_path
    assert_response :success
  end

  test "should not get new" do
    get new_adjustment_path
    assert_redirected_to new_user_session_path
  end

  test "should create adjustment" do
    sign_in @sarah
    assert_difference("Adjustment.count") do
      post adjustments_path, params: { adjustment: { adjustment_reason_id: @adjustment.adjustment_reason_id, amount: @adjustment.amount, date: @adjustment.date, details: @adjustment.details, employee_id: @adjustment.employee_id, spoke_to: @adjustment.spoke_to } }
    end

    assert_redirected_to adjustments_path
  end

  test "should not create adjustment" do
    assert_no_difference("Adjustment.count") do
      post adjustments_path, params: { adjustment: { adjustment_reason_id: @adjustment.adjustment_reason_id, amount: @adjustment.amount, date: @adjustment.date, details: @adjustment.details, employee_id: @adjustment.employee_id, spoke_to: @adjustment.spoke_to } }
    end
  end

  test "should get edit" do
    sign_in @sarah
    get edit_adjustment_path(@adjustment)
    assert_response :success
  end

  test "should update adjustment" do
    sign_in @sarah
    new_amount = @adjustment.amount + 1.55
    patch adjustment_path(@adjustment), params: { adjustment: { adjustment_reason_id: @adjustment.adjustment_reason_id, amount: new_amount, date: @adjustment.date, details: "new details", employee_id: @adjustment.employee_id, spoke_to: "new spoke to" } }
    assert_redirected_to adjustment_path(@adjustment)
    @adjustment.reload
    assert_equal new_amount, @adjustment.amount
    assert_equal "new details", @adjustment.details
    assert_equal "new spoke to", @adjustment.spoke_to
  end

  test "should not update adjustment" do
    new_amount = @adjustment.amount + 1.55
    patch adjustment_path(@adjustment), params: { adjustment: { adjustment_reason_id: @adjustment.adjustment_reason_id, amount: new_amount, date: @adjustment.date, details: "new details", employee_id: @adjustment.employee_id, spoke_to: "new spoke to" } }
    assert_redirected_to new_user_session_path
    @adjustment.reload
    assert_not_equal new_amount, @adjustment.amount
    assert_not_equal "new details", @adjustment.details
    assert_not_equal "new spoke to", @adjustment.spoke_to
  end
end
