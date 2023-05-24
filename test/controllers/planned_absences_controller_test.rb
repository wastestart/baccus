require "test_helper"

class PlannedAbsencesControllerTest < ActionDispatch::IntegrationTest
  setup do
    @planned_absence = planned_absences(:one)
    @sarah = users(:sarah)
    @employee = employees(:five)
  end

  test "should get index" do
    sign_in @sarah
    get planned_absences_path
    assert_response :success
    planned_absences = assigns(:planned_absences)
    assert_equal 2, planned_absences.count    
    assert_select "a[href=?]", "/planned_absences/#{@planned_absence.id}/edit"
  end

  test "should get index - employee" do
    sign_in @sarah
    get employee_planned_absences_path(@planned_absence.employee)
    assert_response :success
    planned_absences = assigns(:planned_absences)
    assert_equal 1, planned_absences.count
    assert_select "a[href=?]", "/employees/#{@planned_absence.employee.id}/planned_absences/#{@planned_absence.id}/edit"    
  end

  test "should not get index" do
    get planned_absences_path
    assert_redirected_to new_user_session_path
  end

  test "should get new" do
    sign_in @sarah
    get new_planned_absence_path
    assert_response :success
    url = assigns(:url)
    assert_equal planned_absences_path, url
  end

  test "should get new for employee" do
    sign_in @sarah
    get new_employee_planned_absence_path(@employee)
    assert_response :success
    planned_absence = assigns(:planned_absence)
    url = assigns(:url)
    assert_equal @employee, planned_absence.employee
    assert_equal employee_planned_absences_path(@employee), url
  end

  test "should get new for date" do
    sign_in @sarah
    date = Date.today
    date_as_i = date.to_time.to_i
    get new_date_planned_absence_path(date_as_i)
    assert_response :success
    planned_absence = assigns(:planned_absence)
    url = assigns(:url)
    assert_equal date, planned_absence.start_date
    assert_equal date, planned_absence.end_date
    assert_equal date_planned_absences_path(date_as_i), url
  end  

  test "should not get new" do
    get new_planned_absence_path
    assert_redirected_to new_user_session_path
  end

  test "should get edit" do
    sign_in @sarah
    get edit_planned_absence_path(@planned_absence)
    assert_response :success
    url = assigns(:url)
    assert_equal planned_absence_path(@planned_absence), url
  end

  test "should get edit for employee" do
    sign_in @sarah
    get edit_employee_planned_absence_path(@planned_absence.employee, @planned_absence)
    assert_response :success
    employee = assigns(:employee)
    url = assigns(:url)
    assert_equal @planned_absence.employee, employee
    assert_equal employee_planned_absence_path(@planned_absence.employee, @planned_absence), url
  end

  test "should get edit for date" do
    sign_in @sarah
    date = Date.today
    date_as_i = date.to_time.to_i
    get edit_date_planned_absence_path(date_as_i, @planned_absence)
    assert_response :success
    url = assigns(:url)
    assert_equal date_planned_absence_path(date_as_i, @planned_absence), url
  end

  test "should not get edit" do
    get edit_planned_absence_path(@planned_absence)
    assert_redirected_to new_user_session_path
  end
end
