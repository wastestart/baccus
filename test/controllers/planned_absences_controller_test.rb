require "test_helper"

class PlannedAbsencesControllerTest < ActionDispatch::IntegrationTest
  include Devise::Test::IntegrationHelpers

  setup do
    @planned_absence = planned_absences(:one)
    @sarah = users(:sarah)
    @employee = employees(:five)
    @reason = adjustment_reasons(:one)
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

  test "should create planned_absence" do
    sign_in @sarah
    assert_difference("PlannedAbsence.count") do
      post planned_absences_path, params: { planned_absence: { duty_type_id: @planned_absence.duty_type_id, employee_id: @planned_absence.employee_id, end_date: @planned_absence.end_date, notes: @planned_absence.notes, start_date: @planned_absence.start_date } }
    end

    assert_redirected_to planned_absences_path
  end

  test "should create planned_absence for employee" do
    sign_in @sarah
    assert_difference("PlannedAbsence.count") do
      post employee_planned_absences_path(@planned_absence.employee), params: { planned_absence: { duty_type_id: @planned_absence.duty_type_id, employee_id: @planned_absence.employee_id, end_date: @planned_absence.end_date, notes: @planned_absence.notes, start_date: @planned_absence.start_date } }
    end

    assert_redirected_to employee_path(@planned_absence.employee, {tab: "absences"}) 
  end

  test "should create planned_absence for date" do
    sign_in @sarah
    date = Date.today
    date_as_i = date.to_time.to_i
    assert_difference("PlannedAbsence.count") do
      assert_difference("Adjustment.count", +2) do
        post date_planned_absences_path(date_as_i), params: { planned_absence: { duty_type_id: @planned_absence.duty_type_id, employee_id: @planned_absence.employee_id, end_date: date + 1.day, notes: @planned_absence.notes, start_date: date,
                                                                                 adjustments_attributes: [{ adjustment_reason_id: @reason.id, amount: @reason.amount, date: date, details: "test 1" },
                                                                                                          { adjustment_reason_id: @reason.id, amount: @reason.amount, date: date + 1.day, details: "test 1" }]} }
      end
    end

    assert_redirected_to schedules_path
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

  test "should update planned_absence for employee" do
    sign_in @sarah
    old_active = @planned_absence.active
    new_start = @planned_absence.start_date + 1.day
    new_end = @planned_absence.end_date + 1.day
    patch employee_planned_absence_path(@planned_absence.employee, @planned_absence), params: { planned_absence: {active: !@planned_absence.active, duty_type_id: @planned_absence.duty_type_id, employee_id: @planned_absence.employee_id, end_date: new_end, notes: "new notes", start_date: new_start } }
    assert_redirected_to employee_path(@planned_absence.employee, {tab: "absences"}) 
    @planned_absence.reload
    assert_equal !old_active, @planned_absence.active
    assert_equal new_start, @planned_absence.start_date
    assert_equal new_end, @planned_absence.end_date
    assert_equal "new notes", @planned_absence.notes
  end

  test "should update planned_absence for date" do
    sign_in @sarah
    old_active = @planned_absence.active
    new_start = @planned_absence.start_date + 1.day
    new_end = @planned_absence.end_date + 1.day
    date = Date.today
    date_as_i = date.to_time.to_i
    patch date_planned_absence_path(date_as_i, @planned_absence), params: { planned_absence: {active: !@planned_absence.active, duty_type_id: @planned_absence.duty_type_id, employee_id: @planned_absence.employee_id, end_date: new_end, notes: "new notes", start_date: new_start } }
    assert_redirected_to schedules_path
    @planned_absence.reload
    assert_equal !old_active, @planned_absence.active
    assert_equal new_start, @planned_absence.start_date
    assert_equal new_end, @planned_absence.end_date
    assert_equal "new notes", @planned_absence.notes
  end


  test "should update planned_absence for date updating adjustments" do
    sign_in @sarah
    date = Date.today
    date_as_i = date.to_time.to_i    
    assert_difference("Adjustment.count", +2) do
      patch date_planned_absence_path(date_as_i, @planned_absence), params: { planned_absence: {active: !@planned_absence.active, duty_type_id: @planned_absence.duty_type_id, employee_id: @planned_absence.employee_id, end_date: @planned_absence.end_date + 1.day, notes: "new notes", start_date:  @planned_absence.start_date,
                                                                              adjustments_attributes: [{ adjustment_reason_id: @reason.id, employee_id: @planned_absence.employee_id, amount: @reason.amount, date: @planned_absence.end_date + 1.day, details: "test 2" },
                                                                                                      { adjustment_reason_id: @reason.id, employee_id: @planned_absence.employee_id, amount: @reason.amount, date: @planned_absence.start_date, details: "test 2" }]} }
    end
    assert_redirected_to schedules_path

    @planned_absence.reload
    assert_difference("Adjustment.count", -1) do
      patch date_planned_absence_path(date_as_i, @planned_absence), params: { planned_absence: {active: !@planned_absence.active, duty_type_id: @planned_absence.duty_type_id, employee_id: @planned_absence.employee_id, end_date: @planned_absence.end_date + 1.day, notes: "new notes", start_date:  @planned_absence.start_date,
                                                                              adjustments_attributes: [{id: @planned_absence.adjustments[0].id, employee_id: @planned_absence.employee_id, adjustment_reason_id: @reason.id, amount: @reason.amount, date: @planned_absence.end_date + 1.day, details: "test 2", _destroy: 0 },
                                                                                                      {id: @planned_absence.adjustments[0].id,  employee_id: @planned_absence.employee_id, adjustment_reason_id: @reason.id, amount: @reason.amount, date: @planned_absence.start_date, details: "test 2", _destroy: 1}]} }
    end
    assert_redirected_to schedules_path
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
