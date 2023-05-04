require "test_helper"

class DutyTypesControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  setup do
    @duty_type = duty_types(:one)
    @bob = users(:bob)
    @sarah = users(:sarah)
    @adjustment_reason = adjustment_reasons(:one)
  end

  test "should get index" do
    sign_in @bob
    get duty_types_path
    assert_response :success
  end

  test "should not get index" do
    get duty_types_path
    assert_redirected_to new_user_session_path
  end

  test "should not get index not admin" do
    sign_in @sarah
    get duty_types_path
    assert_redirected_to root_path
  end

  test "should get new" do
    sign_in @bob
    get new_duty_type_path
    assert_response :success
  end

  test "should create duty_type" do
    sign_in @bob
    assert_difference("DutyType.count") do
      post duty_types_path, params: { duty_type: { active: @duty_type.active, authorised: @duty_type.authorised, description: "new description", working: @duty_type.working, payroll_groups: [1,2,3] } }
    end

    assert_redirected_to duty_types_path
  end

  test "should not create duty_type invalid" do
    sign_in @bob
    assert_no_difference("DutyType.count") do
      post duty_types_path, params: { duty_type: { active: @duty_type.active, authorised: @duty_type.authorised, description: nil, working: @duty_type.working } }
    end

    assert_template :new
  end

  test "should create duty_type not admin" do
    sign_in @sarah
    assert_no_difference("DutyType.count") do
      post duty_types_path, params: { duty_type: { active: @duty_type.active, authorised: @duty_type.authorised, description: "new description", working: @duty_type.working } }
    end

    assert_redirected_to root_path
  end
  
  test "should not get edit" do
    get edit_duty_type_path(@duty_type)
    assert_redirected_to new_user_session_path
  end

  test "should get edit" do
    sign_in @bob
    get edit_duty_type_path(@duty_type)
    assert_response :success
  end  

  test "should update duty_type" do
    sign_in @bob
    old_active = @duty_type.active
    old_working = @duty_type.working
    old_authorised = @duty_type.authorised
    old_exclude_time_log_exception_report = @duty_type.exclude_time_log_exception_report
    patch duty_type_path(@duty_type), params: { duty_type: { default_adjustment_reason_id: @adjustment_reason.id, exclude_time_log_exception_report: !@duty_type.exclude_time_log_exception_report, active: !@duty_type.active, authorised: !@duty_type.authorised, description: "new description", working: !@duty_type.working, payroll_groups: [6,5,4] } }
    assert_redirected_to duty_types_path
    @duty_type.reload
    assert_not_equal old_active, @duty_type.active
    assert_not_equal old_working, @duty_type.working
    assert_not_equal old_authorised, @duty_type.authorised
    assert_not_equal old_exclude_time_log_exception_report, @duty_type.exclude_time_log_exception_report    
    assert_equal @adjustment_reason.id, @duty_type.default_adjustment_reason_id
    assert_equal "new description", @duty_type.description
    assert_equal [6,5,4], @duty_type.payroll_groups
  end
end
