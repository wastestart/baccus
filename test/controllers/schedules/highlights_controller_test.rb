require "test_helper"

class Schedules::HighlightsControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  setup do
    @sarah = users(:sarah)
    @schedule = schedules(:one)
  end

  test "should get update" do
    sign_in @sarah
    put schedule_highlight_path(@schedule.id, "driver_id", format: :turbo_stream), params: {highlight: "1", notes: "test"}
    assert_response :success
    @schedule.reload
    driver_highlight = @schedule.highlights.find { |h| h["cell"] == "driver_id" }
    assert_equal "1", driver_highlight["highlight"]
    assert_equal "test", driver_highlight["notes"]

    put schedule_highlight_path(@schedule.id, "driver_id", format: :turbo_stream), params: {highlight: "0", notes: "blah"}
    assert_response :success
    @schedule.reload
    driver_highlight = @schedule.highlights.find { |h| h["cell"] == "driver_id" }
    assert_equal "0", driver_highlight["highlight"]
    assert_equal "blah", driver_highlight["notes"]

    put schedule_highlight_path(@schedule.id, "helper_a_id", format: :turbo_stream), params: {highlight: "1", notes: "new highlight"}
    assert_response :success
    @schedule.reload
    helper_a_highlight = @schedule.highlights.find { |h| h["cell"] == "helper_a_id" }
    assert_equal "1", helper_a_highlight["highlight"]
    assert_equal "new highlight", helper_a_highlight["notes"]
  end
end
