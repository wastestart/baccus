require "test_helper"

class Employees::TabsControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  setup do
    @sarah = users(:sarah)
    @employee = employees(:one)
  end

  test "should get index" do
    sign_in @sarah
    get employee_tabs_path(@employee)
    assert_response :success
  end
end
