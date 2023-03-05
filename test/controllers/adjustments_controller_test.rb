require "test_helper"

class AdjustmentsControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  setup do
    @adjustment = adjustments(:one)
    @sarah = users(:sarah)
    @employee = employees(:five)
    @date = Date.today
    @date_as_i = @date.to_time.to_i
  end

  test "should get index" do
    sign_in @sarah
    get adjustments_path
    assert_response :success
    adjustments = assigns(:adjustments)
    assert_equal 2, adjustments.count
    assert_select "a[href=?]", "/adjustments/#{@adjustment.id}/edit"
  end

  test "should get index - employee" do
    sign_in @sarah
    get employee_adjustments_path(@adjustment.employee)
    assert_response :success
    adjustments = assigns(:adjustments)
    assert_equal 1, adjustments.count
    assert_select "a[href=?]", "/employees/#{@adjustment.employee.id}/adjustments/#{@adjustment.id}/edit"
  end

  test "should not get index" do
    get adjustments_path
    assert_redirected_to new_user_session_path
  end

  test "should get new" do
    sign_in @sarah
    get new_adjustment_path
    assert_response :success
    url = assigns(:url)
    assert_equal adjustments_path, url
  end

  test "should get new employee" do
    sign_in @sarah
    get new_employee_adjustment_path(@employee)
    assert_response :success
    adjustment = assigns(:adjustment)
    url = assigns(:url)
    assert_equal employee_adjustments_path(@employee), url
    assert_equal @employee, adjustment.employee
  end  

  test "should get new date" do
    sign_in @sarah
    get new_date_adjustment_path(@date_as_i)
    assert_response :success
    adjustment = assigns(:adjustment)
    url = assigns(:url)
    assert_equal date_adjustments_path, url
    assert_equal @date, adjustment.date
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

  test "should get edit" do
    sign_in @sarah
    get edit_adjustment_path(@adjustment)
    assert_response :success
    url = assigns(:url)
    assert_equal adjustment_path(@adjustment), url
  end

  test "should get edit - employee" do
    sign_in @sarah
    get edit_employee_adjustment_path(@adjustment.employee, @adjustment)
    assert_response :success
    url = assigns(:url)
    assert_equal employee_adjustment_path(@adjustment.employee, @adjustment), url
  end

  test "should get edit - date" do
    sign_in @sarah
    get edit_date_adjustment_path(@date_as_i, @adjustment)
    assert_response :success
    url = assigns(:url)
    assert_equal date_adjustment_path(@date_as_i, @adjustment), url
  end
  
  test "should not get edit" do
    get edit_adjustment_path(@adjustment)
    assert_redirected_to new_user_session_path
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
end
