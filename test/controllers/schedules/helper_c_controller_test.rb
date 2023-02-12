require "test_helper"

class Schedules::HelperCControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers
  
  setup do 
    @sarah = users(:sarah)
    @schedule = schedules(:one)
    @employee_five = employees(:five)
  end

  test "should get edit" do
    sign_in @sarah
    get edit_schedule_helper_c_path(@schedule.id)
    assert_response :success
  end

  test "should get update" do
    sign_in @sarah
    put schedule_helper_c_path(@schedule.id, format: :turbo_stream), params: { schedule: { helper_c_id: @employee_five.id } }
    assert_response :success
    @schedule.reload
    assert_equal @employee_five.id, @schedule.helper_c_id
  end

  test "should get show" do
    sign_in @sarah
    get schedule_helper_c_path(@schedule.id)
    assert_response :success
  end
end
