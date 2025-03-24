require "test_helper"

class LocationsControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  setup do
    @location = locations(:one)
    @bob = users(:bob)
    @sarah = users(:sarah)
  end

  test "should get index" do
    sign_in @bob
    get locations_path
    assert_response :success
  end

  test "should not get index not admin" do
    sign_in @sarah
    get locations_path
    assert_redirected_to root_path
  end

  test "should not get index" do
    get locations_path
    assert_redirected_to new_user_session_path
  end

  test "should get new" do
    sign_in @bob
    get new_location_path
    assert_response :success
  end

  test "should create location" do
    sign_in @bob
    assert_difference("Location.count") do
      post locations_url, params: {location: {active: @location.active, address: @location.address, name: @location.name, post_code: @location.post_code, tel_no: @location.tel_no, default_on_call_notes: "on call notes"}}
    end

    assert_redirected_to locations_path
    location = assigns(:location)
    assert_equal "on call notes", location.default_on_call_notes
  end

  test "should not create location invalid" do
    sign_in @bob
    assert_no_difference("Location.count") do
      post locations_url, params: {location: {active: @location.active, address: @location.address, name: nil, post_code: @location.post_code, tel_no: @location.tel_no}}
    end

    assert_template :new
  end

  test "should not create location" do
    sign_in @sarah
    assert_no_difference("Location.count") do
      post locations_url, params: {location: {active: @location.active, address: @location.address, name: @location.name, post_code: @location.post_code, tel_no: @location.tel_no, default_on_call_notes: "new on call notes"}}
    end

    assert_redirected_to root_path
  end

  test "should get edit" do
    sign_in @bob
    get edit_location_path(@location)
    assert_response :success
  end

  test "should update location" do
    sign_in @bob
    old_active = @location.active
    patch location_url(@location), params: {location: {active: !@location.active, address: "new address", auto_determine_spare_vehicles: true, name: "new name", post_code: "new post", tel_no: "new tel", default_on_call_notes: "new all new notes!"}}
    assert_redirected_to locations_path
    @location.reload
    assert_not_equal old_active, @location.active
    assert_equal "new address", @location.address
    assert_equal "new name", @location.name
    assert_equal "new post", @location.post_code
    assert_equal "new tel", @location.tel_no
    assert_equal "new all new notes!", @location.default_on_call_notes
    assert_equal true, @location.auto_determine_spare_vehicles
  end
end
