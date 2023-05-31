class Reports::EmployeePayrollSummary < Reports::Base
  attr_accessor :id, :name, :payroll_no, :total_hours, :location, :role, :number_of_adjustments, :total_adjustments, :total_weekday_hours, 
                :total_saturday_hours, :total_sunday_hours, :total_public_holiday_hours, :days_holidays, :days_absent, :days_paid_leave, 
                :days_unpaid_leave, :days_certified_sick_leave, :days_uncertified_sick_leave, :days_work_sick_leave, :days_parental_leave, :days_not_scheduled,
                :working_days_in_month, :month, :time_records_completed, :weekdays_recorded, :saturday_days_recorded, :sunday_days_recorded, 
                :public_holiday_days_recorded, :total_days_recorded, :total_rate_1_5_hours, :total_rate_2_hours, :subsistence_days_count,
                :daily_contract_hours, :monthly_bonus, :total_absence_days

  def self.run(params)
    param_year = self.param_year(params)
    param_month = self.param_month(params)
    param_location = self.param_location(params)
    employee_payroll_summaries = []
    payroll_planned_absences = Reports::PayrollPlannedAbsence.new(param_year, param_month)
    payroll_days_worked = Reports::PayrollDaysWorked.new(param_year, param_month)
    query = Employee.eager_load(:location, :employee_role).where(active: true).or(Employee.where(id: self.employees_active_in_period(param_year, param_month)))
    query = query.where(location_id: param_location.id) if param_location.present?
    query = query.where(agency: false) unless self.param_include_agency(params)
    query = query.order("locations.name ASC, employee_roles.description ASC, employees.payroll_no ASC")
    query.each do |employee|
      hours_summary = employee.hours_summary(param_year, param_month)
      adjustment_summary = employee.adjustment_summary(param_year, param_month)
      time_records_completed = employee.time_records_completed_in_month?(param_year, param_month) ? "Yes" : "No"
      subsistence_days_count = Reports::EmployeeSubsistenceDays.new(employee, param_year, param_month).subsistence_days_count
      employee_summary = Reports::EmployeePayrollSummary.new(id: employee.id, 
                                                             name: employee.name, 
                                                             month: Date.new(param_year, param_month, 1).strftime("%B %Y"),
                                                             working_days_in_month: employee.working_days_in_month(param_year, param_month),
                                                             payroll_no: employee.payroll_no, 
                                                             daily_contract_hours: employee.default_hours.to_d,
                                                             monthly_bonus: employee.monthly_bonus.to_d,
                                                             location: employee.location&.name,
                                                             role: employee.employee_role&.description,
                                                             time_records_completed: time_records_completed,
                                                             total_hours: hours_summary&.total_hours,
                                                             total_weekday_hours: hours_summary&.total_weekday_hours,
                                                             total_saturday_hours: hours_summary&.total_saturday_hours,
                                                             total_sunday_hours: hours_summary&.total_sunday_hours, 
                                                             total_public_holiday_hours: hours_summary&.total_public_holiday_hours,
                                                             total_rate_1_5_hours: hours_summary&.total_rate_1_5_hours,
                                                             total_rate_2_hours: hours_summary&.total_rate_2_hours,
                                                             weekdays_recorded: payroll_days_worked.days_worked(employee),
                                                             saturday_days_recorded: payroll_days_worked.days_worked_saturday(employee), 
                                                             sunday_days_recorded: payroll_days_worked.days_worked_sunday(employee),
                                                             public_holiday_days_recorded: payroll_days_worked.days_worked_public_holiday(employee),
                                                             number_of_adjustments: adjustment_summary&.number_of_adjustments, 
                                                             total_adjustments: adjustment_summary&.total_adjustments,
                                                             days_holidays: payroll_planned_absences.days_holiday(employee),
                                                             days_absent: payroll_planned_absences.days_absent(employee),
                                                             days_paid_leave: payroll_planned_absences.days_paid_leave(employee),
                                                             days_unpaid_leave: payroll_planned_absences.days_unpaid_leave(employee),
                                                             days_certified_sick_leave: payroll_planned_absences.days_certified_sick_leave(employee),
                                                             days_uncertified_sick_leave: payroll_planned_absences.days_uncertified_sick_leave(employee),
                                                             days_work_sick_leave: payroll_planned_absences.days_work_sick_leave(employee),
                                                             days_parental_leave: payroll_planned_absences.days_parental_leave(employee),
                                                             days_not_scheduled: payroll_planned_absences.days_not_scheduled(employee),
                                                             total_absence_days: payroll_planned_absences.total_absence_days(employee),
                                                             subsistence_days_count: subsistence_days_count)  
      employee_payroll_summaries << employee_summary                                                                      
    end
    employee_payroll_summaries
  end

  def self.employees_active_in_period(year, month)
    employees = []
    employees += PlannedAbsencesLog.where("extract(year from absence_date) = ? AND extract(month from absence_date) = ? AND active = true", year, month).pluck(:employee_id).uniq
    employees += TimeLogEntry.joins(:time_log).where("extract(year from time_logs.date) = ? AND extract(month from time_logs.date) = ?", year, month).pluck(:employee_id).uniq
    employees += Adjustment.where("extract(year from date) = ? AND extract(month from date) = ?", year, month).pluck(:employee_id).uniq

    employees.uniq
  end

  def days_recorded
    # public holidays are not recorded because they are in the weekdays count
    weekdays_recorded.to_i + saturday_days_recorded.to_i + sunday_days_recorded.to_i + days_holidays.to_i + days_absent.to_i + days_paid_leave.to_i + days_unpaid_leave.to_i + days_certified_sick_leave.to_i + days_uncertified_sick_leave.to_i + days_work_sick_leave.to_i + days_parental_leave.to_i + days_not_scheduled.to_i
  end

  def overtime_hours
    total_weekday_hours.to_d - contract_hours_days_worked.to_d
  end

  def total_bonus 
    monthly_bonus.to_d + total_adjustments.to_d
  end

  def contract_hours_days_worked 
    weekdays_recorded.to_d * daily_contract_hours.to_d
  end

  def days_check
    working_days_in_month == days_recorded ? "Yes" : "No"
  end
end