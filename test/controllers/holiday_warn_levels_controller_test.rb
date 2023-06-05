require "test_helper"

class HolidayWarnLevelsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @holiday_warn_level = holiday_warn_levels(:one)
    @bob = users(:bob)
    @sarah = users(:sarah)
    Flipper.enable :holiday_functionality
  end

  test "should get index" do
    sign_in @bob
    get holiday_warn_levels_path
    assert_response :success
  end

  test "should not get index" do
    sign_in @sarah
    get holiday_warn_levels_path
    assert_redirected_to root_path
  end

  test "should get new" do
    sign_in @bob
    get new_holiday_warn_level_path
    assert_response :success
  end

  test "should get edit" do
    sign_in @bob
    get edit_holiday_warn_level_path(@holiday_warn_level)
    assert_response :success
  end
end
