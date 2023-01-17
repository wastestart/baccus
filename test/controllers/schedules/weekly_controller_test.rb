require "test_helper"

class Schedules::WeeklyControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers
  
  setup do 
    @sarah = users(:sarah)
  end

  test "should get index" do
    sign_in @sarah
    get schedules_weekly_index_url
    assert_response :success
  end
end
