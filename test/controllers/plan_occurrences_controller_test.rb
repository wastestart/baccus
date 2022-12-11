require "test_helper"

class PlanOccurrencesControllerTest < ActionDispatch::IntegrationTest
  setup do
    @plan_occurrence = plan_occurrences(:one)
  end

  test "should get index" do
    get plan_occurrences_url
    assert_response :success
  end

  test "should get new" do
    get new_plan_occurrence_url
    assert_response :success
  end

  test "should create plan_occurrence" do
    assert_difference("PlanOccurrence.count") do
      post plan_occurrences_url, params: { plan_occurrence: { active: @plan_occurrence.active, adhoc: @plan_occurrence.adhoc, date: @plan_occurrence.date, driver_id: @plan_occurrence.driver_id, helper_a_id: @plan_occurrence.helper_a_id, helper_b_id: @plan_occurrence.helper_b_id, helper_c_id: @plan_occurrence.helper_c_id, name: @plan_occurrence.name, notes: @plan_occurrence.notes, plan_id: @plan_occurrence.plan_id, vehicle_id: @plan_occurrence.vehicle_id } }
    end

    assert_redirected_to plan_occurrence_url(PlanOccurrence.last)
  end

  test "should show plan_occurrence" do
    get plan_occurrence_url(@plan_occurrence)
    assert_response :success
  end

  test "should get edit" do
    get edit_plan_occurrence_url(@plan_occurrence)
    assert_response :success
  end

  test "should update plan_occurrence" do
    patch plan_occurrence_url(@plan_occurrence), params: { plan_occurrence: { active: @plan_occurrence.active, adhoc: @plan_occurrence.adhoc, date: @plan_occurrence.date, driver_id: @plan_occurrence.driver_id, helper_a_id: @plan_occurrence.helper_a_id, helper_b_id: @plan_occurrence.helper_b_id, helper_c_id: @plan_occurrence.helper_c_id, name: @plan_occurrence.name, notes: @plan_occurrence.notes, plan_id: @plan_occurrence.plan_id, vehicle_id: @plan_occurrence.vehicle_id } }
    assert_redirected_to plan_occurrence_url(@plan_occurrence)
  end

  test "should destroy plan_occurrence" do
    assert_difference("PlanOccurrence.count", -1) do
      delete plan_occurrence_url(@plan_occurrence)
    end

    assert_redirected_to plan_occurrences_url
  end
end
