require "test_helper"

class CalendarControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  setup do
    @bob = users(:bob)
    
  end

  test "should get index" do
    sign_in @bob
    get calendar_index_path
    assert_response :success
  end

  test "should not get index" do
    get calendar_index_path
    assert_redirected_to new_user_session_path
  end  
end
