require "test_helper"

class PlannedAbsencesTest < ActionDispatch::IntegrationTest
  setup do
    @planned_absence = planned_absences(:one)
    @sarah = users(:sarah)
    @employee = employees(:five)
    @reason = adjustment_reasons(:one)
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


  test "should update planned_absence" do
    sign_in @sarah
    old_active = @planned_absence.active
    new_start = @planned_absence.start_date + 1.day
    new_end = @planned_absence.end_date + 1.day
    old_start_half_day = @planned_absence.start_half_day
    old_end_half_day = @planned_absence.end_half_day
    patch planned_absence_path(@planned_absence), params: { planned_absence: {start_half_day: !old_start_half_day, end_half_day: !old_end_half_day, active: !@planned_absence.active, duty_type_id: @planned_absence.duty_type_id, employee_id: @planned_absence.employee_id, end_date: new_end, notes: "new notes", start_date: new_start } }
    assert_redirected_to planned_absences_path
    @planned_absence.reload
    assert_equal !old_active, @planned_absence.active
    assert_equal new_start, @planned_absence.start_date
    assert_equal new_end, @planned_absence.end_date
    assert_equal "new notes", @planned_absence.notes
    assert_equal !old_start_half_day, @planned_absence.start_half_day
    assert_equal !old_end_half_day, @planned_absence.end_half_day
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
