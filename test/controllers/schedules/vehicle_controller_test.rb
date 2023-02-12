require "test_helper"

class Schedules::VehicleControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers
  
  setup do 
    @sarah = users(:sarah)
    @schedule = schedules(:one)
    @vehicle = vehicles(:two)
  end

  test "should get edit" do
    sign_in @sarah
    get edit_schedule_vehicle_path(@schedule.id)
    assert_response :success
  end

  test "should get update" do
    sign_in @sarah
    put schedule_vehicle_path(@schedule.id, format: :turbo_stream), params: { schedule: { vehicle_id: @vehicle.id } }
    assert_response :success
    @schedule.reload
    assert_equal @vehicle.id, @schedule.vehicle_id
  end

  test "should get show" do
    sign_in @sarah
    get schedule_vehicle_path(@schedule.id)
    assert_response :success
  end
end
