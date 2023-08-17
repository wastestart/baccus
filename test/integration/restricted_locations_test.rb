require "test_helper"

class RestrictedLocationsTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  def setup
    @bob = users(:bob)
    @sarah = users(:sarah)
  end

  test "should update the user's restricted locations" do
    sign_in @bob

    get users_path
    assert_response :success
    assert_select "a[href=?]", edit_user_restricted_locations_path(@sarah)

    get edit_user_restricted_locations_path(@sarah)
    assert_response :success

    patch user_restricted_locations_path(@sarah), params: {user: {restricted_locations: [locations(:one).id, locations(:two).id]}}
    assert_redirected_to users_path

    follow_redirect!

    assert_select "td", "MyString1, MyString2"

    @sarah.reload
    assert @sarah.has_restricted_locations?

    get edit_user_restricted_locations_path(@sarah)
    assert_response :success

    patch user_restricted_locations_path(@sarah), params: {user: {restricted_locations: []}}
    assert_redirected_to users_path

    @sarah.reload
    assert_not @sarah.has_restricted_locations?
  end
end
