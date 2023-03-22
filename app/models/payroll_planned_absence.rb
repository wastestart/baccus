class PayrollPlannedAbsence < ApplicationRecord
  ABSENT_PAYROLL_GROUP = 1                                              
  HOLIDAY_PAYROLL_GROUP = 2                                                
  PAID_LEAVE_PAYROLL_GROUP = 3                                               
  PARENTAL_LEAVE_PAYROLL_GROUP = 4                                        
  SICK_CERTIFIED_PAYROLL_GROUP = 5
  SICK_UNCERTIFIED_PAYROLL_GROUP = 6
  SICK_WORK_PAYROLL_GROUP = 7
  UNPAID_LEAVE_PAYROLL_GROUP = 8  
  NOT_SCHEDULED_PAYROLL_GROUP = 9
  RATE_1_5_GROUP = 10
  RATE_2_GROUP = 11
  
  def readonly?
    true
  end

  def self.payroll_planned_absences(first_date, last_date)
    PayrollPlannedAbsence.where("start_date <= ? AND end_date >= ?", last_date, first_date).where(active: true)
  end
end
