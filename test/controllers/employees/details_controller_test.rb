require "test_helper"

class Employees::DetailsControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get employees_details_index_url
    assert_response :success
  end
end
