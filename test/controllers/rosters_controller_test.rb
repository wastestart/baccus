require "test_helper"

class RostersControllerTest < ActionDispatch::IntegrationTest
  setup do
    @roster = rosters(:one)
    @bob = users(:bob)
    sign_in @bob
  end

  test "should get index" do
    get rosters_path
    assert_response :success
    assert_not_nil assigns(:rosters)
  end

  test "should get update" do
    assert_no_difference "Roster.count" do
      patch roster_path(@roster), params: {
        roster: {
          description: "Updated Roster"
        }
      }
    end

    assert_response :success
  end

  test "should get create" do
    assert_difference "Roster.count" do
      assert_difference "OfficeRoster.count" do
        post rosters_path, params: {
          copy_roster_id: @roster.id
        }
      end
    end

    roster = Roster.last
    assert_equal @roster.description + " (Copy)", roster.description
    assert_equal @roster.office_rosters.count, roster.office_rosters.count
  end
end
