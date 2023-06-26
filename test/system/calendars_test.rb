require "application_system_test_case"

class CalendarsTest < ApplicationSystemTestCase
  setup do
    @user = users(:bob)
    sign_in @user
    PublicHoliday.create(date: Time.zone.today, description: "Super Mario Day", active: true)
  end

  test "calendar index" do
    visit calendar_index_url
    assert_selector "h1", text: "Calendar"
    assert_selector "span", text: "Super Mario Day"
  end
end
