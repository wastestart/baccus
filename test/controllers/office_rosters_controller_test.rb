require "test_helper"

class OfficeRostersControllerTest < ActionDispatch::IntegrationTest
  setup do
    @office_roster = office_rosters(:one)
    @bob = users(:bob)
    sign_in @bob
  end

  test "should get index" do
    get office_rosters_path
    assert_response :success
    assert_not_nil assigns(:office_rosters)
  end

  test "should create office_roster" do
    assert_difference("OfficeRoster.count") do
      post office_rosters_url
    end

    assert_redirected_to edit_office_roster_path
    assert_equal "Office roster created successfully", flash[:notice]
  end

  test "should update office_roster" do
    patch office_roster_path(@office_roster), params: {
      office_roster: {
        name: "Updated Name",
        name_color: "#123456",
        monday_text: "Updated Monday"
      }
    }

    assert_redirected_to office_rosters_path
    assert_equal "Office roster updated successfully", flash[:notice]
    @office_roster.reload
    assert_equal "Updated Name", @office_roster.name
    assert_equal "#123456", @office_roster.name_color
    assert_equal "Updated Monday", @office_roster.monday_text
  end

  test "should handle turbo stream update" do
    patch office_roster_url(@office_roster), params: {
      office_roster: {name: "Turbo Update"}
    }, as: :turbo_stream

    assert_response :success
  end

  test "should destroy office_roster" do
    assert_difference("OfficeRoster.count", -1) do
      delete office_roster_url(@office_roster)
    end

    assert_redirected_to edit_office_roster_path
    assert_equal "Office roster deleted successfully", flash[:notice]
  end
end
