require "test_helper"

class ScheduleMaintenanceControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  setup do
    @sarah = users(:sarah)
    @schedule_maintenance = schedule_maintenances(:one)
    @location = locations(:one)
    @schedule_maintenance_new = ScheduleMaintenance.new(date: "2021-01-01", location_id: @location.id)
    @vehicle_1 = vehicles(:one)
    @vehicle_2 = vehicles(:two)
    @vehicle_3 = vehicles(:three)
    @vehicle_4 = vehicles(:four)

    @employee_1 = employees(:one)
    @employee_2 = employees(:two)
    @employee_3 = employees(:three)
    @employee_4 = employees(:four)
  end

  test "should get new" do
    sign_in @sarah
    assert_no_difference("ScheduleMaintenance.count") do
      get new_schedule_maintenance_path, params: {date: @schedule_maintenance.date, location_id: @schedule_maintenance.location_id}
    end

    schedule_maintenance = assigns(:schedule_maintenance)
    assert_equal @schedule_maintenance.date, schedule_maintenance.date
    assert_equal @schedule_maintenance.on_call_notes, schedule_maintenance.on_call_notes

    assert_response :success
  end

  test "should get new and have tab as hidden field" do
    sign_in @sarah
    user_schedule_tab_ids = change_user_to_use_schedule_tabs(@sarah)
    get new_schedule_maintenance_path, params: {date: @schedule_maintenance.date, location_id: @schedule_maintenance.location_id, tab: user_schedule_tab_ids[0].id}
    assert_response :success
    assert_select "input[name='tab'][type='hidden'][value='#{user_schedule_tab_ids[0].id}']"
  end

  test "should get new - should create as not in database" do
    sign_in @sarah
    assert_difference("ScheduleMaintenance.count", +1) do
      get new_schedule_maintenance_path, params: {date: @schedule_maintenance_new.date, location_id: @schedule_maintenance_new.location_id}
    end

    schedule_maintenance = assigns(:schedule_maintenance)
    assert_equal @schedule_maintenance_new.date, schedule_maintenance.date
    assert_equal @location.default_on_call_notes, schedule_maintenance.on_call_notes
    assert_response :success
  end

  test "should not get new" do
    assert_no_difference("ScheduleMaintenance.count") do
      get new_schedule_maintenance_path, params: {date: @schedule_maintenance.date, location_id: @schedule_maintenance.location_id}
    end

    assert_redirected_to new_user_session_path
  end

  test "should get edit" do
    sign_in @sarah
    get edit_schedule_maintenance_path(@schedule_maintenance)
    assert_response :success
  end

  test "should get edit and have tab as hidden field" do
    sign_in @sarah
    user_schedule_tab_ids = change_user_to_use_schedule_tabs(@sarah)
    get edit_schedule_maintenance_path(@schedule_maintenance), params: {tab: user_schedule_tab_ids[0].id}
    assert_response :success
    assert_select "input[name='tab'][type='hidden'][value='#{user_schedule_tab_ids[0].id}']"
  end

  test "should not get edit" do
    get edit_schedule_maintenance_path(@schedule_maintenance)
    assert_redirected_to new_user_session_path
  end

  test "should update schedule_maintenance" do
    sign_in @sarah
    patch schedule_maintenance_path(@schedule_maintenance), params: {schedule_maintenance: {date: @schedule_maintenance.date,
                                                                                            location_id: @schedule_maintenance.location_id,
                                                                                            on_call_notes: "Joey is on call",
                                                                                            off_road_vehicles: [@vehicle_1.id.to_s],
                                                                                            spare_commercial_vehicles: [@vehicle_2.id.to_s, @vehicle_3.id.to_s],
                                                                                            spare_domestic_vehicles: [@vehicle_4.id.to_s],
                                                                                            spare_drivers: [@employee_1.id.to_s],
                                                                                            spare_helpers: [@employee_2.id.to_s, @employee_3.id.to_s, @employee_4.id.to_s]}}
    assert_redirected_to schedules_path

    @schedule_maintenance.reload
    assert_equal [@vehicle_1.id], @schedule_maintenance.off_road_vehicles
    assert_equal [@vehicle_2.id, @vehicle_3.id], @schedule_maintenance.spare_commercial_vehicles
    assert_equal [@vehicle_4.id], @schedule_maintenance.spare_domestic_vehicles
    assert_equal [@employee_1.id], @schedule_maintenance.spare_drivers
    assert_equal [@employee_2.id, @employee_3.id, @employee_4.id], @schedule_maintenance.spare_helpers
    assert_equal "Joey is on call", @schedule_maintenance.on_call_notes

    patch schedule_maintenance_path(@schedule_maintenance), params: {schedule_maintenance: {date: @schedule_maintenance.date,
                                                                                            location_id: @schedule_maintenance.location_id,
                                                                                            off_road_vehicles: [],
                                                                                            spare_commercial_vehicles: [],
                                                                                            spare_domestic_vehicles: [],
                                                                                            spare_drivers: [],
                                                                                            spare_helpers: []}}
    @schedule_maintenance.reload
    assert_equal [nil], @schedule_maintenance.off_road_vehicles
    assert_equal [nil], @schedule_maintenance.spare_commercial_vehicles
    assert_equal [nil], @schedule_maintenance.spare_domestic_vehicles
    assert_equal [nil], @schedule_maintenance.spare_drivers
    assert_equal [nil], @schedule_maintenance.spare_helpers
  end

  test "should update schedule_maintenance with tab" do
    sign_in @sarah
    user_schedule_tab_ids = change_user_to_use_schedule_tabs(@sarah)
    patch schedule_maintenance_path(@schedule_maintenance), params: {schedule_maintenance: {date: @schedule_maintenance.date,
                                                                                            location_id: @schedule_maintenance.location_id,
                                                                                            off_road_vehicles: [@vehicle_1.id.to_s]},

                                                                     tab: user_schedule_tab_ids[0].id}
    assert_redirected_to schedules_path(params: {tab: user_schedule_tab_ids[0].id})
  end

  test "should not update schedule_maintenance" do
    patch schedule_maintenance_path(@schedule_maintenance), params: {schedule_maintenance: {date: @schedule_maintenance.date,
                                                                                            location_id: @schedule_maintenance.location_id,
                                                                                            off_road_vehicles: [@vehicle_1.id.to_s]}}

    assert_redirected_to new_user_session_path
    @schedule_maintenance.reload
    assert_equal [], @schedule_maintenance.off_road_vehicles
  end

  test "should get previous schedule maintenance when doing edit and new" do
    sign_in @sarah

    schedule_maintenance_previous = ScheduleMaintenance.create(date: "2020-12-15", location_id: @location.id)
    assert_difference("ScheduleMaintenance.count", +1) do
      get new_schedule_maintenance_path, params: {date: @schedule_maintenance_new.date, location_id: @schedule_maintenance_new.location_id}
    end
    assert_response :success
    previous_schedule_maintenance = assigns(:previous_schedule_maintenance)
    assert_equal schedule_maintenance_previous.id, previous_schedule_maintenance.id

    schedule_maintenance_previous_later = ScheduleMaintenance.create(date: "2020-12-25", location_id: @location.id)
    assert_no_difference("ScheduleMaintenance.count") do
      get new_schedule_maintenance_path, params: {date: @schedule_maintenance_new.date, location_id: @schedule_maintenance_new.location_id}
    end
    assert_response :success
    previous_schedule_maintenance = assigns(:previous_schedule_maintenance)
    assert_equal schedule_maintenance_previous_later.id, previous_schedule_maintenance.id

    get edit_schedule_maintenance_path(schedule_maintenance_previous_later)
    assert_response :success
    previous_schedule_maintenance = assigns(:previous_schedule_maintenance)
    assert_equal schedule_maintenance_previous.id, previous_schedule_maintenance.id

    get edit_schedule_maintenance_path(previous_schedule_maintenance)
    assert_response :success
    previous_schedule_maintenance = assigns(:previous_schedule_maintenance)
    assert_nil previous_schedule_maintenance.id
  end
end
