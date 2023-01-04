require "test_helper"

class ReportsControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  setup do
    @report = reports(:one)
    @sarah = users(:sarah)
  end

  test "should get index" do
    sign_in @sarah
    get reports_path
    assert_response :success
  end

  test "should not get index" do
    get reports_path
    assert_redirected_to new_user_session_path
  end

  test "should show report" do
    sign_in @sarah
    get report_path(@report)
    assert_response :success
  end

  test "should not show report" do
    get report_path(@report)
    assert_redirected_to new_user_session_path
  end
end
