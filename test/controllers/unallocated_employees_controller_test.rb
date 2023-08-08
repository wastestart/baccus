require "test_helper"

class UnallocatedEmployeesControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  setup do
    @sarah = users(:sarah)
    @schedule = schedules(:one)
    @schedule.update(active: true)
  end

  test "should get index" do
    sign_in @sarah
    get unallocated_employees_path(params: {date: @schedule.date})
    employees = assigns(:employees)
    assert_equal 5, employees.length

    PlannedAbsence.create!(employee: employees.first, start_date: @schedule.date - 4.days, end_date: @schedule.date + 3.days, duty_type: DutyType.find_by(description: "Sick"))
    get unallocated_employees_path(params: {date: @schedule.date})
    assert_response :success
    employees = assigns(:employees)
    assert_equal 4, employees.length

    employees.first.update(active: false)
    get unallocated_employees_path(params: {date: @schedule.date})
    assert_response :success
    employees = assigns(:employees)
    assert_equal 3, employees.length

    @schedule.update(helper_a: employees.first)
    get unallocated_employees_path(params: {date: @schedule.date})
    assert_response :success
    employees = assigns(:employees)
    assert_equal 2, employees.length
  end

  test "should get index - restricted by location" do
    sign_in @sarah
    get unallocated_employees_path(params: {date: @schedule.date, location_id: @schedule.location_id})
    assert_response :success
    employees = assigns(:employees)
    assert_equal 1, employees.length

    planned_absence = PlannedAbsence.create!(employee: employees.first, start_date: @schedule.date, end_date: @schedule.date, duty_type: DutyType.find_by(description: "Sick"))
    get unallocated_employees_path(params: {date: @schedule.date, location_id: @schedule.location_id})
    assert_response :success
    employees = assigns(:employees)
    assert_equal 0, employees.length

    planned_absence.update(active: false)
    get unallocated_employees_path(params: {date: @schedule.date, location_id: @schedule.location_id})
    assert_response :success
    employees = assigns(:employees)
    assert_equal 1, employees.length
  end
end
