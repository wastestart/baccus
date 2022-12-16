require "test_helper"

class PlanOccurrenceExceptionsControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  setup do
    @plan_occurrence = plan_occurrences(:one)
    @bob = users(:bob)
  end

  test "should get index" do
    sign_in @bob
    get plan_occurrence_plan_occurrence_exceptions_path(@plan_occurrence)
    assert_response :success
  end
end
