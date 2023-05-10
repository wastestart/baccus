require "test_helper"

class AdjustmentsTest < ActionDispatch::IntegrationTest

  setup do
    @adjustment = adjustments(:one)
    @sarah = users(:sarah)
    @employee = employees(:five)
    @date = Date.today
    @date_as_i = @date.to_time.to_i
  end

  test "should create adjustment" do
    sign_in @sarah
    assert_difference("Adjustment.count") do
      post adjustments_path, params: { adjustment: { adjustment_reason_id: @adjustment.adjustment_reason_id, amount: @adjustment.amount, date: @adjustment.date, details: @adjustment.details, employee_id: @adjustment.employee_id, spoke_to: @adjustment.spoke_to } }
    end

    assert_redirected_to adjustments_path
  end

  test "should create adjustment - employee" do
    sign_in @sarah
    assert_difference("Adjustment.count") do
      post employee_adjustments_path(@adjustment.employee), params: { adjustment: { adjustment_reason_id: @adjustment.adjustment_reason_id, amount: @adjustment.amount, date: @adjustment.date, details: @adjustment.details, employee_id: @adjustment.employee_id, spoke_to: @adjustment.spoke_to } }
    end

    assert_redirected_to employee_path(@adjustment.employee, {tab: "adjustments"})
  end
  
  test "should create adjustment - date" do
    sign_in @sarah
    assert_difference("Adjustment.count") do
      post date_adjustments_path(@date_as_i), params: { adjustment: { adjustment_reason_id: @adjustment.adjustment_reason_id, amount: @adjustment.amount, date: @date, details: @adjustment.details, employee_id: @adjustment.employee_id, spoke_to: @adjustment.spoke_to } }
    end

    assert_redirected_to schedules_path
  end

  test "should not create adjustment" do
    assert_no_difference("Adjustment.count") do
      post adjustments_path, params: { adjustment: { adjustment_reason_id: @adjustment.adjustment_reason_id, amount: @adjustment.amount, date: @adjustment.date, details: @adjustment.details, employee_id: @adjustment.employee_id, spoke_to: @adjustment.spoke_to } }
    end
  end


  test "should update adjustment" do
    sign_in @sarah
    new_amount = @adjustment.amount + 1.55
    patch adjustment_path(@adjustment), params: { adjustment: { adjustment_reason_id: @adjustment.adjustment_reason_id, amount: new_amount, date: @adjustment.date, details: "new details", employee_id: @adjustment.employee_id, spoke_to: "new spoke to" } }
    assert_redirected_to adjustments_path
    @adjustment.reload
    assert_equal new_amount, @adjustment.amount
    assert_equal "new details", @adjustment.details
    assert_equal "new spoke to", @adjustment.spoke_to
  end

  test "should update adjustment - employee" do
    sign_in @sarah
    new_amount = @adjustment.amount + 1.55
    patch employee_adjustment_path(@adjustment.employee, @adjustment), params: { adjustment: { adjustment_reason_id: @adjustment.adjustment_reason_id, amount: new_amount, date: @adjustment.date, details: "new details", employee_id: @adjustment.employee_id, spoke_to: "new spoke to" } }
    assert_redirected_to employee_path(@adjustment.employee, {tab: "adjustments"})
    @adjustment.reload
    assert_equal new_amount, @adjustment.amount
    assert_equal "new details", @adjustment.details
    assert_equal "new spoke to", @adjustment.spoke_to
  end

  test "should update adjustment - date" do
    sign_in @sarah
    new_amount = @adjustment.amount + 1.55
    patch date_adjustment_path(@date_as_i, @adjustment), params: { adjustment: { adjustment_reason_id: @adjustment.adjustment_reason_id, amount: new_amount, date: @adjustment.date, details: "new details", employee_id: @adjustment.employee_id, spoke_to: "new spoke to" } }
    assert_redirected_to schedules_path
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
  
  test "should destroy adjustment" do
    sign_in @sarah
    assert_difference("Adjustment.count", -1) do
      delete adjustment_path(@adjustment)
    end

    assert_redirected_to adjustments_path
  end

  test "should destroy adjustment - employee" do
    sign_in @sarah
    assert_difference("Adjustment.count", -1) do
      delete employee_adjustment_path(@adjustment.employee, @adjustment)
    end

    assert_redirected_to employee_path(@adjustment.employee, {tab: "adjustments"})
  end

  test "should not destroy adjustment" do
    assert_no_difference("Adjustment.count") do
      delete adjustment_path(@adjustment)
    end
  end
end
