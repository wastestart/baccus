require "test_helper"

class PlansControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  setup do
    @plan = plans(:one)
    @bob = users(:bob)
    @sarah = users(:sarah)
  end

  test "should get index" do
    sign_in @bob
    get plans_path
    assert_response :success
  end

  test "should get index not admin" do
    sign_in @sarah
    get plans_path
    assert_response :success
  end

  test "should not get index not logged in" do
    get plans_path
    assert_redirected_to new_user_session_path
  end

  test "should get new" do
    sign_in @bob
    get new_plan_path
    assert_response :success
  end

  test "should not get new not logged in" do
    get new_plan_path
    assert_redirected_to new_user_session_path
  end

  test "should create plan" do
    sign_in @sarah
    assert_difference("Plan.count") do
      assert_enqueued_with(job: UpdatePlanOccurrencesJob) do
        post plans_path, params: {plan: {position: 1, helper_number: 3, active: @plan.active, driver_id: @plan.driver_id, end_date: @plan.end_date, frequency_type_id: @plan.frequency_type_id, helper_a_id: @plan.helper_a_id, helper_b_id: @plan.helper_b_id, helper_c_id: @plan.helper_c_id, location_id: @plan.location_id, name: @plan.name, route_type_id: @plan.route_type_id, start_date: @plan.start_date, vehicle_id: @plan.vehicle_id, waste_type_id: @plan.waste_type_id}}
      end
    end

    plan = Plan.last
    assert_equal 3, plan.helper_number
    assert_redirected_to plans_path
  end

  test "should not create plan not logged in" do
    assert_no_difference("Plan.count") do
      post plans_path, params: {plan: {position: 1, helper_number: 3, active: @plan.active, driver_id: @plan.driver_id, end_date: @plan.end_date, frequency_type_id: @plan.frequency_type_id, helper_a_id: @plan.helper_a_id, helper_b_id: @plan.helper_b_id, helper_c_id: @plan.helper_c_id, location_id: @plan.location_id, name: @plan.name, route_type_id: @plan.route_type_id, start_date: @plan.start_date, vehicle_id: @plan.vehicle_id, waste_type_id: @plan.waste_type_id}}
    end

    assert_redirected_to new_user_session_path
  end

  test "should not create plan invalid" do
    sign_in @bob
    assert_no_difference("Plan.count") do
      assert_no_enqueued_jobs do
        post plans_path, params: {plan: {position: 1, helper_number: 3, active: @plan.active, driver_id: @plan.driver_id, end_date: @plan.end_date, frequency_type_id: @plan.frequency_type_id, helper_a_id: @plan.helper_a_id, helper_b_id: @plan.helper_b_id, helper_c_id: @plan.helper_c_id, location_id: @plan.location_id, name: nil, route_type_id: @plan.route_type_id, start_date: @plan.start_date, vehicle_id: @plan.vehicle_id, waste_type_id: @plan.waste_type_id}}
      end
    end

    assert_template :new
  end

  test "should show plan" do
    sign_in @bob
    get plan_path(@plan)
    assert_response :success
  end

  test "should get edit" do
    sign_in @bob
    get edit_plan_path(@plan)
    assert_response :success
  end

  test "should update plan" do
    sign_in @sarah
    old_active = @plan.active
    old_no_employee_type_restriction = @plan.no_employee_type_restriction
    assert_enqueued_with(job: UpdatePlanOccurrencesJob) do
      patch plan_path(@plan), params: {plan: {active: !@plan.active, driver_id: @plan.driver_id, end_date: @plan.end_date, frequency_type_id: @plan.frequency_type_id, helper_a_id: @plan.helper_a_id, helper_b_id: @plan.helper_b_id, helper_c_id: @plan.helper_c_id, location_id: @plan.location_id, name: "new name", route_type_id: @plan.route_type_id, start_date: @plan.start_date, vehicle_id: @plan.vehicle_id, waste_type_id: @plan.waste_type_id, position: 3, no_employee_type_restriction: !@plan.no_employee_type_restriction}}
    end
    assert_redirected_to plans_path
    @plan.reload
    assert_not_equal old_active, @plan.active
    assert_equal 3, @plan.position
    assert_equal "new name", @plan.name
    assert_not_equal old_no_employee_type_restriction, @plan.no_employee_type_restriction
  end
end
