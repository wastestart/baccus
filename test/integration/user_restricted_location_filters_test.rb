require "test_helper"

class UserRestrictedLocationFiltersTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers
  # set of tests to ensure that the user's restricted locations are being applied on index pages

  setup do
    @bob = users(:bob)
    @sarah = users(:sarah)
    @sarah.update(restricted_locations: [locations(:one).id])
    Flipper.enable :holiday_functionality
  end

  test "should get calendar index" do
    sign_in @bob
    get calendar_index_path(params: {date: {year: 2022, month: 12}})
    assert_response :success
    calendar = assigns(:calendar)
    assert_equal 2, calendar.plan_occurrences.length
    assert_equal 2, calendar.schedules.length
    assert_equal 2, calendar.time_logs.length

    sign_in @sarah
    get calendar_index_path(params: {date: {year: 2022, month: 12}})
    assert_response :success
    calendar = assigns(:calendar)
    assert_equal 1, calendar.plan_occurrences.length
    assert_equal 1, calendar.schedules.length
    assert_equal 1, calendar.time_logs.length
  end

  test "should get employees index" do
    sign_in @bob
    get employees_path
    assert_response :success
    employees = assigns(:employees)
    assert_equal 6, employees.count

    sign_in @sarah
    get employees_path
    assert_response :success
    employees = assigns(:employees)
    assert_equal 2, employees.count
  end

  test "should get plans index" do
    sign_in @bob
    get plans_path
    assert_response :success
    plans = assigns(:plans)
    assert_equal 2, plans.count

    sign_in @sarah
    get plans_path
    assert_response :success
    plans = assigns(:plans)
    assert_equal 1, plans.count
  end

  test "should get plan occurrences index" do
    sign_in @bob
    get plan_occurrences_path(params: {query: {date_eq: "2022-12-09"}})
    assert_response :success
    plan_occurrences = assigns(:plan_occurrences)
    assert_equal 3, plan_occurrences.count

    sign_in @sarah
    get plan_occurrences_path(params: {query: {date_eq: "2022-12-09"}})
    assert_response :success
    plan_occurrences = assigns(:plan_occurrences)
    assert_equal 2, plan_occurrences.count
  end

  test "should get schedules index" do
    sign_in @bob
    get schedules_path(params: {query: {date_eq: "2022-12-12"}})
    assert_response :success
    schedules = assigns(:schedules)
    assert_equal 3, schedules.count

    sign_in @sarah
    get schedules_path(params: {query: {date_eq: "2022-12-12"}})
    assert_response :success
    schedules = assigns(:schedules)
    assert_equal 2, schedules.count
  end

  test "should get weekly schedules index" do
    sign_in @bob
    get schedules_weekly_index_path(params: {query: {date_eq: "2022-12-12"}})
    assert_response :success
    schedules = assigns(:schedules)
    assert_equal 3, schedules.count
    schedules_4 = assigns(:schedules_4)
    assert_equal 1, schedules_4.count, "should only have one schedule on the 16th"

    sign_in @sarah
    get schedules_weekly_index_path(params: {query: {date_eq: "2022-12-12"}})
    assert_response :success
    schedules = assigns(:schedules)
    assert_equal 2, schedules.count
    schedules_4 = assigns(:schedules_4)
    assert_equal 0, schedules_4.count, "should have no schedule on the 16th - wrong location"
  end

  test "should get time logs index" do
    sign_in @bob
    get time_logs_path
    assert_response :success
    time_logs = assigns(:time_logs)
    assert_equal 2, time_logs.count

    sign_in @sarah
    get time_logs_path
    assert_response :success
    time_logs = assigns(:time_logs)
    assert_equal 1, time_logs.count
  end

  test "should get calendar_planned_absences_path" do
    sign_in @bob
    get calendar_planned_absences_path(params: {date: {year: 2022, month: 12}})
    assert_response :success
    calendar = assigns(:calendar)
    assert_equal 2, calendar.absences.length

    sign_in @sarah
    get calendar_planned_absences_path(params: {date: {year: 2022, month: 12}})
    assert_response :success
    calendar = assigns(:calendar)
    assert_equal 1, calendar.absences.length
  end

  test "should get planned absences index" do
    sign_in @bob
    get planned_absences_path
    assert_response :success
    planned_absences = assigns(:planned_absences)
    assert_equal 2, planned_absences.count

    sign_in @sarah
    get planned_absences_path
    assert_response :success
    planned_absences = assigns(:planned_absences)
    assert_equal 1, planned_absences.count
  end

  test "should get planned absences - day controller" do
    sign_in @bob
    get planned_absences_days_path(params: {date: "2022-12-15"})
    assert_response :success
    planned_absences = assigns(:planned_absences)
    assert_equal 2, planned_absences.count

    sign_in @sarah
    get planned_absences_days_path(params: {date: "2022-12-15"})
    assert_response :success
    planned_absences = assigns(:planned_absences)
    assert_equal 1, planned_absences.count
  end

  test "should get employee entitlements index" do
    entitlement_period = entitlement_periods(:two)
    sign_in @bob
    get entitlement_period_employees_path(params: {query: {entitlement_period_id: entitlement_period.id}})
    assert_response :success
    employee_entitlements = assigns(:emplyoee_entitlement_periods)
    assert_equal 1, employee_entitlements.count

    sign_in @sarah
    get entitlement_period_employees_path(params: {query: {entitlement_period_id: entitlement_period.id}})
    assert_response :success
    employee_entitlements = assigns(:emplyoee_entitlement_periods)
    assert_equal 0, employee_entitlements.count
  end

  test "should get holiday requests index" do
    sign_in @bob
    get holiday_requests_path
    assert_response :success
    holiday_requests = assigns(:holiday_requests)
    assert_equal 1, holiday_requests.count

    sign_in @sarah
    get holiday_requests_path
    assert_response :success
    holiday_requests = assigns(:holiday_requests)
    assert_equal 0, holiday_requests.count
  end

  test "should get adjustments index" do
    sign_in @bob
    get adjustments_path
    assert_response :success
    adjustments = assigns(:adjustments)
    assert_equal 2, adjustments.count

    sign_in @sarah
    get adjustments_path
    assert_response :success
    adjustments = assigns(:adjustments)
    assert_equal 1, adjustments.count
  end

  test "should get adjustments - day controller" do
    sign_in @bob
    get adjustments_days_path(params: {date: "2023-01-03"})
    assert_response :success
    adjustments = assigns(:adjustments)
    assert_equal 2, adjustments.count

    sign_in @sarah
    get adjustments_days_path(params: {date: "2023-01-03"})
    assert_response :success
    adjustments = assigns(:adjustments)
    assert_equal 1, adjustments.count
  end

  test "should get vehicles index" do
    sign_in @bob
    get vehicles_path
    assert_response :success
    vehicles = assigns(:vehicles)
    assert_equal 4, vehicles.count

    sign_in @sarah
    get vehicles_path
    assert_response :success
    vehicles = assigns(:vehicles)
    assert_equal 1, vehicles.count
  end

  test "should get unallocated employees index" do
    sign_in @bob
    get unallocated_employees_path(params: {date: Date.today})
    assert_response :success
    employees = assigns(:employees)
    assert_equal 6, employees.count

    sign_in @sarah
    get unallocated_employees_path(params: {date: Date.today})
    assert_response :success
    employees = assigns(:employees)
    assert_equal 2, employees.count
  end
end
