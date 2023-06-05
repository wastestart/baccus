require "test_helper"

class HolidayWarnLevelsTest < ActionDispatch::IntegrationTest
  setup do
    @holiday_warn_level = holiday_warn_levels(:one)
    @bob = users(:bob)
    Flipper.enable :holiday_functionality
  end

  test "should create holiday_warn_level" do
    sign_in @bob

    get new_holiday_warn_level_path
    assert_response :success

    assert_difference("HolidayWarnLevel.count") do
      post holiday_warn_levels_path, params: { holiday_warn_level: { employee_role_id: @holiday_warn_level.employee_role_id, location_id: @holiday_warn_level.location_id, overridable: @holiday_warn_level.overridable, stop_level: @holiday_warn_level.stop_level, warn_level: @holiday_warn_level.warn_level } }
    end

    assert_redirected_to holiday_warn_levels_path
  end


  test "should update holiday_warn_level" do
    sign_in @bob
    
    old_overridable = @holiday_warn_level.overridable

    get edit_holiday_warn_level_path(@holiday_warn_level)
    assert_response :success


    patch holiday_warn_level_path(@holiday_warn_level), params: { holiday_warn_level: { employee_role_id: @holiday_warn_level.employee_role_id, location_id: @holiday_warn_level.location_id, overridable: !old_overridable, stop_level: 66, warn_level: 33 } }
    assert_redirected_to holiday_warn_levels_path

    @holiday_warn_level.reload
    assert_equal !old_overridable, @holiday_warn_level.overridable
    assert_equal 66, @holiday_warn_level.stop_level
    assert_equal 33, @holiday_warn_level.warn_level
  end
end
