require "test_helper"

class PlanOccurrencesControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  setup do
    @plan_occurrence = plan_occurrences(:one)
    @sarah = users(:sarah)
    @plan_modification_reason = plan_modification_reasons(:two)
    @trainee = employees(:trainee)
  end

  test "should get index" do
    sign_in @sarah
    get plan_occurrences_path
    assert_response :success
  end

  test "should not get index if not signed in" do
    get plan_occurrences_path
    assert_redirected_to new_user_session_path
  end

  test "should get new" do
    sign_in @sarah
    get new_plan_occurrence_path
    assert_response :success
  end  

  test "should create plan_occurrence" do
    sign_in @sarah
    assert_difference("PlanOccurrence.count") do
      post plan_occurrences_path, params: { plan_occurrence: {location_id: locations(:one).id, active: @plan_occurrence.active, adhoc: true, date: @plan_occurrence.date, driver_id: @plan_occurrence.driver_id, helper_a_id: @plan_occurrence.helper_a_id, helper_b_id: @plan_occurrence.helper_b_id, helper_c_id: @plan_occurrence.helper_c_id, name: @plan_occurrence.name, notes: @plan_occurrence.notes, plan_id: nil, vehicle_id: @plan_occurrence.vehicle_id } }
    end

    assert_redirected_to plan_occurrences_path
    plan_occurrence = PlanOccurrence.last
    assert_equal true, plan_occurrence.adhoc
    assert_equal locations(:one), plan_occurrence.location
  end

  test "should get edit" do
    sign_in @sarah
    get edit_plan_occurrence_path(@plan_occurrence)
    assert_response :success
  end

  test "should update plan_occurrence" do
    sign_in @sarah
    patch plan_occurrence_path(@plan_occurrence), params: { plan_occurrence: {helper_number: 2, plan_modification_reason_id: @plan_modification_reason.id, active: @plan_occurrence.active, adhoc: @plan_occurrence.adhoc, date: @plan_occurrence.date, driver_id: @plan_occurrence.driver_id, helper_a_id: @plan_occurrence.helper_a_id, helper_b_id: @plan_occurrence.helper_b_id, helper_c_id: @plan_occurrence.helper_c_id, name: "new name", notes: @plan_occurrence.notes, plan_id: nil, vehicle_id: @plan_occurrence.vehicle_id } }
    assert_redirected_to plan_occurrences_path
    @plan_occurrence.reload
    assert_equal "new name", @plan_occurrence.name
    assert_equal @plan_modification_reason, @plan_occurrence.plan_modification_reason
    assert_equal 2, @plan_occurrence.helper_number
  end


  test "should update plan_occurrence to add trainee" do
    sign_in @sarah
    patch plan_occurrence_path(@plan_occurrence), params: { plan_occurrence: { trainee_id: @trainee.id, plan_modification_reason_id: @plan_modification_reason.id } }
    assert_redirected_to plan_occurrences_path
    @plan_occurrence.reload
    assert_equal @trainee, @plan_occurrence.trainee
  end  
end
