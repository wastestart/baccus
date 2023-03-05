require "test_helper"

class PlannedAbsences::DaysControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  setup do
    @sarah = users(:sarah)
  end

  test "should get index" do
    sign_in @sarah
    get planned_absences_days_path
    assert_response :success
  end

  test "should not get index" do
    get planned_absences_days_path
    assert_redirected_to new_user_session_path
  end
  
end
