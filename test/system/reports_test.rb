require "application_system_test_case"

class ReportsTest < ApplicationSystemTestCase
  setup do
    @report = reports(:one)
    @user = users(:bob)
    sign_in @user
  end

  test "visiting the index" do
    visit reports_path
    assert_selector "h1", text: "Reports"
  end
end
