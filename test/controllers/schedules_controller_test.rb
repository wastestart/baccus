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
    maintenance_paths = assigns(:maintenance_paths)
    assert_equal 3, maintenance_paths.length

    @sarah.update(restricted_locations: [locations(:one).id])
    get schedules_path
    assert_response :success
    maintenance_paths = assigns(:maintenance_paths)
    assert_equal 1, maintenance_paths.length
  end

  test "should get index with schedule tabs" do
    sign_in @sarah
    user_schedule_tab_ids = change_user_to_use_schedule_tabs(@sarah)
    get schedules_path
    assert_response :success
    maintenance_paths = assigns(:maintenance_paths)
    assert_equal 1, maintenance_paths.length

    assert_select "a", text: "Location 1, Type 1"
    assert_select "a", text: "Location 2, Type 2"
    assert_select "a[href=?]", schedules_path(params: {tab: user_schedule_tab_ids[0]})
    assert_select "a[href=?]", schedules_path(params: {tab: user_schedule_tab_ids[1]})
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

  test "should get new with selected schedule tab" do
    sign_in @sarah
    user_schedule_tab_ids = change_user_to_use_schedule_tabs(@sarah)
    get new_schedule_path(params: {tab: user_schedule_tab_ids[0]})
    assert_response :success
    assert_select "input[name='tab'][type='hidden'][value='#{user_schedule_tab_ids[0].id}']"
  end

  test "should create schedule" do
    sign_in @sarah
    assert_difference("Schedule.count") do
      post schedules_path, params: {schedule: {helper_number: 2,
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
                                               vehicle_id: @schedule.vehicle_id,
                                               route_type_id: route_types(:two).id,
                                               waste_type_id: waste_types(:two).id,
                                               position: 201}}
    end

    assert_redirected_to schedules_path
    schedule = Schedule.last
    assert_equal locations(:one), schedule.location
    assert_equal 2, schedule.helper_number
    assert_equal employees(:trainee), schedule.trainee
    assert_equal route_types(:two).id, schedule.route_type_id
    assert_equal waste_types(:two).id, schedule.waste_type_id
    assert_equal 201, schedule.position
  end

  test "should create schedule with selected schedule tab" do
    sign_in @sarah
    user_schedule_tab_ids = change_user_to_use_schedule_tabs(@sarah)

    assert_difference("Schedule.count") do
      post schedules_path, params: {schedule: {helper_number: 2,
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
                                               vehicle_id: @schedule.vehicle_id,
                                               route_type_id: route_types(:two).id,
                                               waste_type_id: waste_types(:two).id,
                                               position: 201},
                                    tab: user_schedule_tab_ids[0].id}
    end

    assert_redirected_to schedules_path(params: {tab: user_schedule_tab_ids[0]})
    schedule = Schedule.last
    assert_equal locations(:one), schedule.location
    assert_equal 201, schedule.position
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

  test "should get edit with selected schedule tab" do
    sign_in @sarah
    user_schedule_tab_ids = change_user_to_use_schedule_tabs(@sarah)
    get edit_schedule_path(@schedule, params: {tab: user_schedule_tab_ids[0]})
    assert_response :success
    assert_select "input[name='tab'][type='hidden'][value='#{user_schedule_tab_ids[0].id}']"
  end

  test "should update schedule" do
    sign_in @sarah
    old_active = @schedule.active
    new_date = @schedule.date + 1.day
    old_position = @schedule.position || 33
    schedule_weiging = 134.456
    schedule_count = 3
    patch schedule_path(@schedule), params: {schedule: {active: @schedule.active, adhoc: @schedule.adhoc, date: new_date, driver_id: @schedule.driver_id,
                                                        helper_a_id: @schedule.helper_a_id, helper_b_id: @schedule.helper_b_id, helper_c_id: @schedule.helper_c_id,
                                                        name: @schedule.name, notes: @schedule.notes, plan_modification_reason_id: @schedule.plan_modification_reason_id,
                                                        plan_occurrence_id: @schedule.plan_occurrence_id, vehicle_id: @schedule.vehicle_id, schedule_weighings_count: schedule_count,
                                                        schedule_weighings_total: schedule_weiging, position: old_position + 1}}
    assert_redirected_to schedules_path
    @schedule.reload
    assert_equal old_active, @schedule.active
    assert_equal new_date, @schedule.date
    assert_equal schedule_weiging, @schedule.schedule_weighings_total
    assert_equal schedule_count, @schedule.schedule_weighings_count
    assert_equal old_position + 1, @schedule.position
  end

  test "should update schedule with selected schedule tab" do
    sign_in @sarah
    new_date = @schedule.date + 1.day
    user_schedule_tab_ids = change_user_to_use_schedule_tabs(@sarah)
    patch schedule_path(@schedule), params: {schedule: {active: @schedule.active, adhoc: @schedule.adhoc, date: new_date, driver_id: @schedule.driver_id,
                                                        helper_a_id: @schedule.helper_a_id, helper_b_id: @schedule.helper_b_id, helper_c_id: @schedule.helper_c_id,
                                                        name: @schedule.name, notes: @schedule.notes, plan_modification_reason_id: @schedule.plan_modification_reason_id,
                                                        plan_occurrence_id: @schedule.plan_occurrence_id, vehicle_id: @schedule.vehicle_id, schedule_weighings_count: 0,
                                                        schedule_weighings_total: 0, position: 2},
                                             tab: user_schedule_tab_ids[0].id}
    assert_redirected_to schedules_path(params: {tab: user_schedule_tab_ids[0]})
    @schedule.reload
    assert_equal new_date, @schedule.date
  end
end
