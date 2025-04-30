require "test_helper"

class PlannedAbsences::CalendarControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  setup do
    @sarah = users(:sarah)
    @employee = employees(:one)
    PlannedAbsence.create!(
      employee: @employee,
      start_date: Time.zone.today,
      end_date: Time.zone.today + 1.day,
      duty_type: duty_types(:three)
    )

    @route_type = route_types(:one)
  end

  test "should get index" do
    sign_in @sarah
    get calendar_planned_absences_path
    assert_response :success
    calendar = assigns(:calendar)
    assert_equal Time.zone.today.year, calendar.year
    assert_equal Time.zone.today.month, calendar.month
    assert_equal 0, calendar.location_id
    assert_equal [], calendar.restricted_locations
    assert_equal 0, calendar.route_type_id

    assert_equal 1, calendar.absences.length

    get calendar_planned_absences_path(route_type_id: @route_type.id)
    assert_response :success
    calendar = assigns(:calendar)
    assert_equal Time.zone.today.year, calendar.year
    assert_equal Time.zone.today.month, calendar.month
    assert_equal 0, calendar.location_id
    assert_equal [], calendar.restricted_locations
    assert_equal @route_type.id, calendar.route_type_id

    assert_equal 0, calendar.absences.length

    @employee.update!(restricted_route_types: [@route_type.id])

    get calendar_planned_absences_path(route_type_id: @route_type.id)
    assert_response :success
    calendar = assigns(:calendar)
    assert_equal Time.zone.today.year, calendar.year
    assert_equal Time.zone.today.month, calendar.month
    assert_equal 0, calendar.location_id
    assert_equal [], calendar.restricted_locations
    assert_equal @route_type.id, calendar.route_type_id

    assert_equal 1, calendar.absences.length
  end

  test "should not get index" do
    get calendar_planned_absences_path
    assert_redirected_to new_user_session_path
  end
end
