require "test_helper"

class OfficeRosterControllerTest < ActionDispatch::IntegrationTest
  test "should get edit" do
    @bob = users(:bob)
    sign_in @bob
    get edit_office_roster_path
    assert_response :success
  end
end
