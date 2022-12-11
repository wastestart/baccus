require "test_helper"

class PlanModificationReasonsControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  setup do
    @plan_modification_reason = plan_modification_reasons(:one)
    @bob = users(:bob)
    @sarah = users(:sarah)
  end

  test "should get index" do
    sign_in @bob
    get plan_modification_reasons_path
    assert_response :success
  end

  test "should not get index - not logged on" do
    get plan_modification_reasons_path
    assert_redirected_to new_user_session_path
  end

  test "should not get index - not admin" do
    sign_in @sarah
    get plan_modification_reasons_path
    assert_redirected_to root_path
  end

  test "should get new" do
    sign_in @bob
    get new_plan_modification_reason_path
    assert_response :success
  end

  test "should not get new - not logged on" do
    get new_plan_modification_reason_path
    assert_redirected_to new_user_session_path
  end

  test "should not get new - not admin" do
    sign_in @sarah
    get new_plan_modification_reason_path
    assert_redirected_to root_path
  end
  
  test "should create plan_modification_reason" do
    sign_in @bob
    assert_difference("PlanModificationReason.count") do
      post plan_modification_reasons_path, params: { plan_modification_reason: { active: @plan_modification_reason.active, description: "new description", overrideable: @plan_modification_reason.overrideable } }
    end

    assert_redirected_to plan_modification_reasons_path
  end

  test "should not create plan_modification_reason" do
    sign_in @bob
    assert_no_difference("PlanModificationReason.count") do
      post plan_modification_reasons_path, params: { plan_modification_reason: { active: @plan_modification_reason.active, description: nil, overrideable: @plan_modification_reason.overrideable } }
    end
  end

  test "should get edit" do
    sign_in @bob
    get edit_plan_modification_reason_path(@plan_modification_reason)
    assert_response :success
  end

  test "should update plan_modification_reason" do
    sign_in @bob
    @old_active = @plan_modification_reason.active
    @old_overrideable = @plan_modification_reason.overrideable
    patch plan_modification_reason_path(@plan_modification_reason), params: { plan_modification_reason: { active: !@plan_modification_reason.active, description: "new description", overrideable: !@plan_modification_reason.overrideable } }
    assert_redirected_to plan_modification_reasons_path
    @plan_modification_reason.reload
    assert_not_equal @old_active, @plan_modification_reason.active
    assert_not_equal @old_overrideable, @plan_modification_reason.overrideable
    assert_equal "new description", @plan_modification_reason.description
  end
end
