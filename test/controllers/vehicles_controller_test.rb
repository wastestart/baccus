require "test_helper"

class VehiclesControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  setup do
    @vehicle = vehicles(:one)
    @bob = users(:bob)
    @sarah = users(:sarah)
  end

  test "should get index" do
    sign_in @bob
    get vehicles_path
    assert_response :success
  end

  test "should not get index" do
    get vehicles_path
    assert_redirected_to new_user_session_path
  end

  test "should get index not admin" do
    sign_in @sarah
    get vehicles_path
    assert_response :success
  end

  test "should get new" do
    sign_in @bob
    get new_vehicle_path
    assert_response :success
  end

  test "should create vehicle" do
    sign_in @bob
    assert_difference("Vehicle.count") do
      post vehicles_path, params: {vehicle: {active: @vehicle.active, hired: @vehicle.hired, location_id: @vehicle.location_id, notes: @vehicle.notes, registration_no: "brand new registration"}}
    end

    assert_redirected_to vehicles_path
  end

  test "should create vehicle with route type" do
    sign_in @bob
    assert_difference("Vehicle.count") do
      post vehicles_path, params: {vehicle: {active: @vehicle.active, hired: @vehicle.hired, location_id: @vehicle.location_id, restricted_route_types: [route_types(:one).id], notes: @vehicle.notes, registration_no: "brand new registration"}}
    end

    assert_redirected_to vehicles_path
    vehicle = Vehicle.last
    assert_equal [route_types(:one).id], vehicle.restricted_route_types
  end

  test "should not create vehicle" do
    sign_in @bob
    assert_no_difference("Vehicle.count") do
      post vehicles_path, params: {vehicle: {active: @vehicle.active, hired: @vehicle.hired, location_id: @vehicle.location_id, notes: @vehicle.notes, registration_no: nil}}
    end

    assert_template :new
  end

  test "should get edit" do
    sign_in @bob
    get edit_vehicle_path(@vehicle)
    assert_response :success
  end

  test "should update vehicle" do
    sign_in @bob
    old_active = @vehicle.active
    old_hired = @vehicle.hired
    patch vehicle_path(@vehicle), params: {vehicle: {active: !@vehicle.active, hired: !@vehicle.hired, location_id: @vehicle.location_id, restricted_route_types: [route_types(:one).id], notes: "new notes", registration_no: "new registration_no"}}
    assert_redirected_to vehicles_path
    @vehicle.reload
    assert_not_equal old_active, @vehicle.active
    assert_not_equal old_hired, @vehicle.hired
    assert_equal "new notes", @vehicle.notes
    assert_equal "new registration_no", @vehicle.registration_no
    assert_equal [route_types(:one).id], @vehicle.restricted_route_types
  end
end
