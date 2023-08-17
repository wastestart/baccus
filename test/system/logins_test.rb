require "application_system_test_case"

class LoginsTest < ApplicationSystemTestCase
  setup do
    @user = users(:bob)
  end

  test "users can login from root path" do
    visit root_path

    assert_selector "h1", text: "Baccus"

    click_on "Log In"

    fill_in "Email", with: @user.email
    fill_in "Password", with: "password"

    click_button "Log In"
  end
end
