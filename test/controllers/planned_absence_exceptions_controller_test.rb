require "test_helper"

class PlannedAbsenceExceptionsControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  setup do
    @sarah = users(:sarah)
    @planned_absence = planned_absences(:one)
  end

  test "should get index" do
    sign_in @sarah
    assert_not_nil @planned_absence
    get planned_absence_planned_absence_exceptions_path(@planned_absence.id)
    assert_response :success
  end
end
