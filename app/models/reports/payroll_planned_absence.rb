class Reports::PayrollPlannedAbsence
  attr_accessor :first_date, :last_date, :payroll_planned_absences

  def initialize(year, month)
    @first_date = Date.new(year, month, 1)
    @last_date = first_date.end_of_month
    @payroll_planned_absences = PayrollPlannedAbsence.payroll_planned_absences(@first_date, @last_date)
  end

  def days_absent(employee)
    count_days(@payroll_planned_absences.select { |ppa| ppa.absent_payroll_group == true && ppa.employee_id == employee.id }, employee.workdays_in_week)
  end

  def days_holiday(employee)
    count_days(@payroll_planned_absences.select { |ppa| ppa.holiday_payroll_group == true && ppa.employee_id == employee.id }, employee.workdays_in_week)
  end

  def days_paid_leave(employee)
    count_days(@payroll_planned_absences.select { |ppa| ppa.paid_leave_payroll_group == true && ppa.employee_id == employee.id }, employee.workdays_in_week)
  end

  def days_unpaid_leave(employee)
    count_days(@payroll_planned_absences.select { |ppa| ppa.unpaid_leave_payroll_group == true && ppa.employee_id == employee.id }, employee.workdays_in_week)
  end

  def days_certified_sick_leave(employee)
    count_days(@payroll_planned_absences.select { |ppa| ppa.sick_certified_payroll_group == true && ppa.employee_id == employee.id }, employee.workdays_in_week)
  end

  def days_uncertified_sick_leave(employee)
    count_days(@payroll_planned_absences.select { |ppa| ppa.sick_uncertified_payroll_group == true && ppa.employee_id == employee.id }, employee.workdays_in_week)
  end

  def days_work_sick_leave(employee)
    count_days(@payroll_planned_absences.select { |ppa| ppa.sick_work_payroll_group == true && ppa.employee_id == employee.id }, employee.workdays_in_week)
  end

  def days_parental_leave(employee)
    count_days(@payroll_planned_absences.select { |ppa| ppa.parental_leave_payroll_group == true && ppa.employee_id == employee.id }, employee.workdays_in_week)
  end
  
  def days_not_scheduled(employee)
    count_days(@payroll_planned_absences.select { |ppa| ppa.not_scheduled_payroll_group == true && ppa.employee_id == employee.id }, employee.workdays_in_week)
  end

  def total_absence_days(employee)
    count_days(@payroll_planned_absences.select { |ppa| (ppa.absent_payroll_group == true ||
                                                         ppa.unpaid_leave_payroll_group == true ||      
                                                         ppa.sick_uncertified_payroll_group == true ||
                                                         ppa.sick_work_payroll_group == true ||
                                                         ppa.sick_certified_payroll_group == true ) && ppa.employee_id == employee.id }, employee.workdays_in_week)
  end

  private 

  def count_days(target_absences, end_day_of_week = 5)
    count = 0 
    target_absences.each do |absence|
      start_date = [absence.start_date, @first_date].max
      end_date = [absence.end_date, @last_date].min
      working_days = (start_date..end_date).select {|date| (1..end_day_of_week).include?(date.wday) }
      count += working_days.count
    end
    count 
  end

end