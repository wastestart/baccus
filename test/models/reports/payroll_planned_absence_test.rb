require "test_helper"

class PayrollPlannedAbsenceTest < ActiveSupport::TestCase

  setup do 
    create_duty_types
    @this_month = "1 Mar 2023".to_date # 1st March 2023 is a Wednesday
    @next_month = @this_month.next_month # 1st April 2023 is a Saturday
    @last_month = @this_month.last_month # 1st February 2023 is a Wednesday

    @employee_one = employees(:one)
    @employee_two = employees(:two)
    @employee_three = employees(:three)
    @employee_four = employees(:four)
  end

  test "count of absent absences" do
    create_absences(@absent_type)
    payroll_planned_absences = Reports::PayrollPlannedAbsence.new(@this_month.year, @this_month.month)
    assert_days_absent(payroll_planned_absences)
    assert_total_absence_days(payroll_planned_absences)
  end

  test "count of holiday absences" do
    create_absences(@holiday_type)
    payroll_planned_absences = Reports::PayrollPlannedAbsence.new(@this_month.year, @this_month.month)
    assert_days_holidays(payroll_planned_absences)
    assert_total_absence_days_not_included(payroll_planned_absences)
  end

  test "count of paid absences" do
    create_absences(@paid_type)
    payroll_planned_absences = Reports::PayrollPlannedAbsence.new(@this_month.year, @this_month.month)
    assert_days_paid_leave(payroll_planned_absences)
    assert_total_absence_days_not_included(payroll_planned_absences)
  end

  test "count of unpaid absences" do
    create_absences(@unpaid_type)
    payroll_planned_absences = Reports::PayrollPlannedAbsence.new(@this_month.year, @this_month.month)
    assert_days_unpaid_leave(payroll_planned_absences)
    assert_total_absence_days(payroll_planned_absences)
  end

  test "count of sick certified absences" do
    create_absences(@sick_cert_type)
    payroll_planned_absences = Reports::PayrollPlannedAbsence.new(@this_month.year, @this_month.month)
    assert_days_sick_certified(payroll_planned_absences)
    assert_total_absence_days(payroll_planned_absences)    
  end

  test "count of sick uncertified absences" do
    create_absences(@sick_uncert_type)
    payroll_planned_absences = Reports::PayrollPlannedAbsence.new(@this_month.year, @this_month.month)
    assert_days_sick_uncertified(payroll_planned_absences)
    assert_total_absence_days(payroll_planned_absences)
  end

  test "count of sick work absences" do
    create_absences(@sick_work_type)
    payroll_planned_absences = Reports::PayrollPlannedAbsence.new(@this_month.year, @this_month.month)
    assert_days_sick_work(payroll_planned_absences)
    assert_total_absence_days(payroll_planned_absences)
  end

  test "count of parental absences" do
    create_absences(@parental_type)
    payroll_planned_absences = Reports::PayrollPlannedAbsence.new(@this_month.year, @this_month.month)
    assert_days_parental_leave(payroll_planned_absences)
    assert_total_absence_days_not_included(payroll_planned_absences)
  end

  test "count of not scheduled absences" do
    create_absences(@not_type)
    payroll_planned_absences = Reports::PayrollPlannedAbsence.new(@this_month.year, @this_month.month)
    assert_days_not_scheduled(payroll_planned_absences)
    assert_total_absence_days_not_included(payroll_planned_absences)
  end

  test "count of all absences" do
    create_absences(@all_types)
    payroll_planned_absences = Reports::PayrollPlannedAbsence.new(@this_month.year, @this_month.month)
    assert_days_absent(payroll_planned_absences)
    assert_days_holidays(payroll_planned_absences)
    assert_days_paid_leave(payroll_planned_absences)
    assert_days_unpaid_leave(payroll_planned_absences)
    assert_days_sick_certified(payroll_planned_absences)
    assert_days_sick_uncertified(payroll_planned_absences)
    assert_days_sick_work(payroll_planned_absences)
    assert_days_parental_leave(payroll_planned_absences)
    assert_days_not_scheduled(payroll_planned_absences)
    assert_total_absence_days(payroll_planned_absences)
  end

  test "count of not scheduled absences - 6 day week" do
    @employee_one.update(include_saturday_as_workday: true)
    @employee_two.update(include_saturday_as_workday: true)
    @employee_three.update(include_saturday_as_workday: true)
    @employee_four.update(include_saturday_as_workday: true)
    create_absences(@not_type)
    payroll_planned_absences = Reports::PayrollPlannedAbsence.new(@this_month.year, @this_month.month)
    assert_days_not_scheduled_6_days(payroll_planned_absences)
  end

  private 

  def create_duty_types
    @absent_type = DutyType.create!(description: "Absent", payroll_groups: [1], active: true)
    @holiday_type = DutyType.create!(description: "Holiday", payroll_groups: [2], active: true)
    @paid_type = DutyType.create!(description: "Paid", payroll_groups: [3], active: true)
    @parental_type = DutyType.create!(description: "Parental", payroll_groups: [4], active: true)
    @sick_cert_type = DutyType.create!(description: "SickCert", payroll_groups: [5], active: true)
    @sick_uncert_type = DutyType.create!(description: "SickUnCert", payroll_groups: [6], active: true)
    @sick_work_type = DutyType.create!(description: "SickWork", payroll_groups: [7], active: true)
    @unpaid_type = DutyType.create!(description: "UnPaid", payroll_groups: [8], active: true)
    @not_type = DutyType.create!(description: "Not", payroll_groups: [9], active: true)
    @all_types = DutyType.create!(description: "AllInOneBigHappyFamily", payroll_groups: [1,2,3,4,5,6,7,8,9], active: true)
  end

  def create_absences(type)
    create_absence(@employee_one, type, @last_month, @last_month + 15.days)
    create_absence(@employee_one, type, @this_month, @this_month + 5.days) # 5 days (W,Th,F,S,S,M), 4 working days if 5 day week, 5 if 6 day week
    create_absence(@employee_one, type, @this_month + 15.days, @this_month + 15.days) # 1 day (Th), 1 working day if 5 day week, 1 if 6 day week
    create_absence(@employee_two, type, @this_month - 5.days, @this_month + 1.days) # 2 days (W,T), 2 working days if 5 day week, 2 if 6 day week
    create_absence(@employee_three, type, @next_month - 9.days, @next_month + 15.days) # 8 days (Th,F,S,S,M,T,W,Th,F), 7 working days if 5 day week, 8 if 6 day week
    create_absence(@employee_three, type, @next_month, @next_month + 15.days)
  end

  def create_absence(employee, type, start_date, end_date)
    PlannedAbsence.create!(employee_id: employee.id, duty_type_id: type.id, start_date: start_date, end_date: end_date, active: true)
  end

  def assert_days_absent(payroll_planned_absences)
    assert_equal 4, payroll_planned_absences.payroll_planned_absences.length

    assert_equal 5, payroll_planned_absences.days_absent(@employee_one)
    assert_equal 2, payroll_planned_absences.days_absent(@employee_two)
    assert_equal 7, payroll_planned_absences.days_absent(@employee_three)
    assert_equal 0, payroll_planned_absences.days_absent(@employee_four)    
  end

  def assert_total_absence_days(payroll_planned_absences)
    assert_equal 4, payroll_planned_absences.payroll_planned_absences.length

    assert_equal 5, payroll_planned_absences.total_absence_days(@employee_one)
    assert_equal 2, payroll_planned_absences.total_absence_days(@employee_two)
    assert_equal 7, payroll_planned_absences.total_absence_days(@employee_three)
    assert_equal 0, payroll_planned_absences.total_absence_days(@employee_four)    
  end

  def assert_total_absence_days_not_included(payroll_planned_absences)
    assert_equal 4, payroll_planned_absences.payroll_planned_absences.length

    assert_equal 0, payroll_planned_absences.total_absence_days(@employee_one)
    assert_equal 0, payroll_planned_absences.total_absence_days(@employee_two)
    assert_equal 0, payroll_planned_absences.total_absence_days(@employee_three)
    assert_equal 0, payroll_planned_absences.total_absence_days(@employee_four)    
  end  

  def assert_days_holidays(payroll_planned_absences)
    assert_equal 4, payroll_planned_absences.payroll_planned_absences.length

    assert_equal 5, payroll_planned_absences.days_holiday(@employee_one)
    assert_equal 2, payroll_planned_absences.days_holiday(@employee_two)
    assert_equal 7, payroll_planned_absences.days_holiday(@employee_three)
    assert_equal 0, payroll_planned_absences.days_holiday(@employee_four)    
  end

  def assert_days_paid_leave(payroll_planned_absences)
    assert_equal 4, payroll_planned_absences.payroll_planned_absences.length

    assert_equal 5, payroll_planned_absences.days_paid_leave(@employee_one)
    assert_equal 2, payroll_planned_absences.days_paid_leave(@employee_two)
    assert_equal 7, payroll_planned_absences.days_paid_leave(@employee_three)
    assert_equal 0, payroll_planned_absences.days_paid_leave(@employee_four)    
  end

  def assert_days_unpaid_leave(payroll_planned_absences)
    assert_equal 4, payroll_planned_absences.payroll_planned_absences.length

    assert_equal 5, payroll_planned_absences.days_unpaid_leave(@employee_one)
    assert_equal 2, payroll_planned_absences.days_unpaid_leave(@employee_two)
    assert_equal 7, payroll_planned_absences.days_unpaid_leave(@employee_three)
    assert_equal 0, payroll_planned_absences.days_unpaid_leave(@employee_four)    
  end

  def assert_days_sick_certified(payroll_planned_absences)
    assert_equal 4, payroll_planned_absences.payroll_planned_absences.length

    assert_equal 5, payroll_planned_absences.days_certified_sick_leave(@employee_one)
    assert_equal 2, payroll_planned_absences.days_certified_sick_leave(@employee_two)
    assert_equal 7, payroll_planned_absences.days_certified_sick_leave(@employee_three)
    assert_equal 0, payroll_planned_absences.days_certified_sick_leave(@employee_four)    
  end

  def assert_days_sick_uncertified(payroll_planned_absences)
    assert_equal 4, payroll_planned_absences.payroll_planned_absences.length

    assert_equal 5, payroll_planned_absences.days_uncertified_sick_leave(@employee_one)
    assert_equal 2, payroll_planned_absences.days_uncertified_sick_leave(@employee_two)
    assert_equal 7, payroll_planned_absences.days_uncertified_sick_leave(@employee_three)
    assert_equal 0, payroll_planned_absences.days_uncertified_sick_leave(@employee_four)    
  end

  def assert_days_sick_work(payroll_planned_absences)
    assert_equal 4, payroll_planned_absences.payroll_planned_absences.length

    assert_equal 5, payroll_planned_absences.days_work_sick_leave(@employee_one)
    assert_equal 2, payroll_planned_absences.days_work_sick_leave(@employee_two)
    assert_equal 7, payroll_planned_absences.days_work_sick_leave(@employee_three)
    assert_equal 0, payroll_planned_absences.days_work_sick_leave(@employee_four)    
  end

  def assert_days_parental_leave(payroll_planned_absences)
    assert_equal 4, payroll_planned_absences.payroll_planned_absences.length

    assert_equal 5, payroll_planned_absences.days_parental_leave(@employee_one)
    assert_equal 2, payroll_planned_absences.days_parental_leave(@employee_two)
    assert_equal 7, payroll_planned_absences.days_parental_leave(@employee_three)
    assert_equal 0, payroll_planned_absences.days_parental_leave(@employee_four)    
  end

  def assert_days_not_scheduled(payroll_planned_absences)
    assert_equal 4, payroll_planned_absences.payroll_planned_absences.length

    assert_equal 5, payroll_planned_absences.days_not_scheduled(@employee_one)
    assert_equal 2, payroll_planned_absences.days_not_scheduled(@employee_two)
    assert_equal 7, payroll_planned_absences.days_not_scheduled(@employee_three)
    assert_equal 0, payroll_planned_absences.days_not_scheduled(@employee_four)    
  end

  def assert_days_not_scheduled_6_days(payroll_planned_absences)
    assert_equal 4, payroll_planned_absences.payroll_planned_absences.length

    assert_equal 6, payroll_planned_absences.days_not_scheduled(@employee_one)
    assert_equal 2, payroll_planned_absences.days_not_scheduled(@employee_two)
    assert_equal 8, payroll_planned_absences.days_not_scheduled(@employee_three)
    assert_equal 0, payroll_planned_absences.days_not_scheduled(@employee_four)    
  end
end