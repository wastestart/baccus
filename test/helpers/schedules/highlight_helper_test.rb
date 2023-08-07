require "test_helper"

class Schedules::HighlightHelperTest < ActionView::TestCase
  setup do
    @schedule = schedules(:one)
    @schedule.highlights = [{cell: "driver_id", highlight: "1", notes: "test"}, {cell: "helper_a_id", highlight: "0", notes: "blah"}]
  end

  test "should return highlight background class" do
    assert_equal "bg-yellow-200", highlight_background_class(@schedule, "driver_id")
    assert_equal "", highlight_background_class(@schedule, "helper_a_id")
    assert_equal "", highlight_background_class(@schedule, "helper_b_id")
  end

  test "should return highlight value" do
    assert_equal "1", highlight_value(@schedule, "driver_id")
    assert_equal "0", highlight_value(@schedule, "helper_a_id")
    assert_equal "0", highlight_value(@schedule, "helper_b_id")
  end

  test "should return notes value" do
    assert_equal "test", notes_value(@schedule, "driver_id")
    assert_equal "blah", notes_value(@schedule, "helper_a_id")
    assert_equal "", notes_value(@schedule, "helper_b_id")
  end
end
