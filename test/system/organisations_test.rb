require "application_system_test_case"

class OrganisationsTest < ApplicationSystemTestCase
  setup do
    @organisation = organisations(:one)
    @user = users(:bob)
    sign_in @user    
  end

  test "should update Organisation" do
    visit edit_organisation_path(@organisation)

    fill_in "Name", with: "Updated Name"
    click_on "Update Organisation"

    assert_current_path calendar_index_path
  end
end
