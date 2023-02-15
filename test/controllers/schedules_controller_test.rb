require "test_helper"

class SchedulesControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  setup do
    @schedule = schedules(:one)
    @sarah = users(:sarah)
  end

  test "should get index" do
    sign_in @sarah
    get schedules_path
    assert_response :success
  end

  test "should not get index" do
    get schedules_path
    assert_redirected_to new_user_session_path
  end

  test "should get new" do
    sign_in @sarah
    get new_schedule_path
    assert_response :success
  end

  test "should create schedule" do
    sign_in @sarah
    assert_difference("Schedule.count") do
      post schedules_path, params: { schedule: {helper_number: 2, 
                                                location_id: locations(:one).id, 
                                                active: @schedule.active, 
                                                adhoc: true, 
                                                date: @schedule.date, 
                                                driver_id: @schedule.driver_id, 
                                                helper_a_id: @schedule.helper_a_id, 
                                                helper_b_id: @schedule.helper_b_id, 
                                                helper_c_id: @schedule.helper_c_id, 
                                                trainee_id: employees(:trainee).id,
                                                notes: @schedule.notes, 
                                                plan_modification_reason_id: @schedule.plan_modification_reason_id, 
                                                plan_occurrence_id: nil, 
                                                name: "New Adhoc", 
                                                vehicle_id: @schedule.vehicle_id } }
    end

    assert_redirected_to schedules_path
    schedule = Schedule.last
    assert_equal locations(:one), schedule.location
    assert_equal 2, schedule.helper_number
    assert_equal employees(:trainee), schedule.trainee
  end

  test "should show schedule" do
    sign_in @sarah
    get schedule_path(@schedule)
    assert_response :success
  end

  test "should get edit" do
    sign_in @sarah
    get edit_schedule_path(@schedule)
    assert_response :success
  end

  test "should update schedule" do
    sign_in @sarah
    old_active = @schedule.active
    new_date = @schedule.date + 1.day
    schedule_weiging = 134.456
    schedule_count = 3
    patch schedule_path(@schedule), params: { schedule: { active: @schedule.active, adhoc: @schedule.adhoc, date: new_date, driver_id: @schedule.driver_id, helper_a_id: @schedule.helper_a_id, helper_b_id: @schedule.helper_b_id, helper_c_id: @schedule.helper_c_id, name: @schedule.name, notes: @schedule.notes, plan_modification_reason_id: @schedule.plan_modification_reason_id, plan_occurrence_id: @schedule.plan_occurrence_id, vehicle_id: @schedule.vehicle_id, schedule_weighings_count: schedule_count, schedule_weighings_total: schedule_weiging } }
    assert_redirected_to schedules_path
    @schedule.reload
    assert_equal old_active, @schedule.active
    assert_equal new_date, @schedule.date
    assert_equal schedule_weiging, @schedule.schedule_weighings_total
    assert_equal schedule_count, @schedule.schedule_weighings_count
  end
end
