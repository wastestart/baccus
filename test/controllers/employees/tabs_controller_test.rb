require "test_helper"

class Employees::TabsControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get employees_tabs_index_url
    assert_response :success
  end
end
