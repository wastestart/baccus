require "test_helper"

class SelectHelperTest < ActionView::TestCase
  # Everything is run in the context of our ActionView::TestCase class, so the helpers have access to the methods inside our test suite.
  attr_accessor :current_user

  setup do
    sarah = users(:sarah)
    sarah.update(restricted_locations: [locations(:one).id])
    @current_user = sarah
  end

  test "should return only locations have access to" do
    select_locations = locations_for_select
    assert_equal 1, select_locations.count
  end

  test "should return all the locations" do
    @current_user = users(:bob)
    select_locations = locations_for_select
    assert_equal 3, select_locations.count
  end
end
