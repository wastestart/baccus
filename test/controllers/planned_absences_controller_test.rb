require "test_helper"

class PlannedAbsencesControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  setup do
    @planned_absence = planned_absences(:one)
    @sarah = users(:sarah)
  end

  test "should get index" do
    sign_in @sarah
    get planned_absences_path
    assert_response :success
  end

  test "should not get index" do
    get planned_absences_path
    assert_redirected_to new_user_session_path
  end

  test "should get new" do
    sign_in @sarah
    get new_planned_absence_path
    assert_response :success
  end

  test "should not get new" do
    get new_planned_absence_path
    assert_redirected_to new_user_session_path
  end

  test "should create planned_absence" do
    sign_in @sarah
    assert_difference("PlannedAbsence.count") do
      post planned_absences_path, params: { planned_absence: { duty_type_id: @planned_absence.duty_type_id, employee_id: @planned_absence.employee_id, end_date: @planned_absence.end_date, notes: @planned_absence.notes, start_date: @planned_absence.start_date } }
    end

    assert_redirected_to planned_absences_path
  end

  test "should not create planned_absence" do
    assert_no_difference("PlannedAbsence.count") do
      post planned_absences_path, params: { planned_absence: { duty_type_id: @planned_absence.duty_type_id, employee_id: @planned_absence.employee_id, end_date: @planned_absence.end_date, notes: @planned_absence.notes, start_date: @planned_absence.start_date } }
    end

    assert_redirected_to new_user_session_path
  end

  test "should get edit" do
    sign_in @sarah
    get edit_planned_absence_path(@planned_absence)
    assert_response :success
  end

  test "should not get edit" do
    get edit_planned_absence_path(@planned_absence)
    assert_redirected_to new_user_session_path
  end

  test "should update planned_absence" do
    sign_in @sarah
    old_active = @planned_absence.active
    new_start = @planned_absence.start_date + 1.day
    new_end = @planned_absence.end_date + 1.day
    patch planned_absence_path(@planned_absence), params: { planned_absence: {active: !@planned_absence.active, duty_type_id: @planned_absence.duty_type_id, employee_id: @planned_absence.employee_id, end_date: new_end, notes: "new notes", start_date: new_start } }
    assert_redirected_to planned_absences_path
    @planned_absence.reload
    assert_equal !old_active, @planned_absence.active
    assert_equal new_start, @planned_absence.start_date
    assert_equal new_end, @planned_absence.end_date
    assert_equal "new notes", @planned_absence.notes
  end

  test "should not update planned_absence" do
    old_active = @planned_absence.active
    new_start = @planned_absence.start_date + 1.day
    new_end = @planned_absence.end_date + 1.day
    patch planned_absence_path(@planned_absence), params: { planned_absence: {active: !@planned_absence.active, duty_type_id: @planned_absence.duty_type_id, employee_id: @planned_absence.employee_id, end_date: new_end, notes: "new notes", start_date: new_start } }
    assert_redirected_to new_user_session_path
    @planned_absence.reload
    assert_equal old_active, @planned_absence.active
    assert_not_equal new_start, @planned_absence.start_date
    assert_not_equal new_end, @planned_absence.end_date
    assert_not_equal "new notes", @planned_absence.notes
  end
end
