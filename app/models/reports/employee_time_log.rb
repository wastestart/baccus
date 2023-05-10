class Reports::EmployeeTimeLog < Reports::Base
  attr_accessor :id, :employee_id, :date, :name, :payroll_no, :schedule, :location, :role, :duty, :start_time, :end_time, :hours_worked, :day_of_week, :public_holiday

  def self.run(params, preview = false)
    param_year = self.param_year(params)
    param_month = self.param_month(params)
    param_location = self.param_location(params)
    param_include_agency = self.param_include_agency(params)
    time_logs = []
    public_holidays = PublicHoliday.where("extract(year from date) = ? AND extract(month from date) = ? AND active = true", param_year, param_month)
    query = TimeLogEntry.joins(:time_log).eager_load(:schedule, :employee_role, :duty_type, employee: :location).where("extract(year from time_logs.date) = ? AND extract(month from time_logs.date) = ?", param_year, param_month)
    query = query.where("employees.location_id = ?", param_location.id) if param_location.present?
    query = query.where("employees.agency = false") unless param_include_agency
    query = query.where("duty_types.working = true")
    query = query.limit(100) if preview
    query.order("time_logs.date").each do |time_log_entry|
      next if time_log_entry.time_log.date.wday == 0 && time_log_entry.hours_worked.to_d == 0.0
      next if time_log_entry.time_log.date.wday == 6 && time_log_entry.hours_worked.to_d == 0.0 && time_log_entry.employee.include_saturday_as_workday == false
      next if time_log_entry.employee.employment_end_date.present? && time_log_entry.employee.employment_end_date < time_log_entry.time_log.date
      public_holiday = public_holidays.find { |ph| ph.date == time_log_entry.time_log.date }
      time_logs << Reports::EmployeeTimeLog.new(id: time_log_entry.id, 
                                                employee_id: time_log_entry.employee_id,                                                 
                                                date: time_log_entry.time_log.date.strftime("%d/%m/%Y"), 
                                                day_of_week: time_log_entry.time_log.date.strftime("%A"),
                                                name: time_log_entry.employee.name, 
                                                payroll_no: time_log_entry.employee.payroll_no, 
                                                schedule: time_log_entry.schedule&.name, 
                                                location: time_log_entry.employee.location&.name,
                                                role: time_log_entry.employee_role&.description, 
                                                duty: time_log_entry.duty_type&.description, 
                                                public_holiday: public_holiday&.description,
                                                start_time: time_log_entry.start_time&.strftime("%H:%M"), 
                                                end_time: time_log_entry.end_time&.strftime("%H:%M"), 
                                                hours_worked: time_log_entry.hours_worked)
    end

    absences = PlannedAbsencesLog.where("extract(year from absence_date) = ? AND extract(month from absence_date) = ? AND active = true", param_year, param_month)
    absences = absences.where("location_id = ?", param_location.id) if param_location.present?
    absences = absences.where("agency = false") unless param_include_agency
    absences = absences.limit(100) if preview
    absences.each do |absence|
      next if absence.absence_date.wday == 0
      next if absence.absence_date.wday == 6 && absence.include_saturday_as_workday == false
      next if absence.employment_end_date.present? && absence.employment_end_date < absence.absence_date
      public_holiday = public_holidays.find { |ph| ph.date == absence.absence_date }
      time_logs << Reports::EmployeeTimeLog.new(id: absence.id, 
                                                employee_id: absence.employee_id,                                                 
                                                date: absence.absence_date.strftime("%d/%m/%Y"), 
                                                day_of_week: absence.absence_date.strftime("%A"),
                                                name: absence.name, 
                                                payroll_no: absence.payroll_no, 
                                                schedule: "", 
                                                location: absence.location_name,
                                                role: absence.employee_role, 
                                                duty: absence.duty_type, 
                                                public_holiday: public_holiday&.description)
    end

    time_logs.sort { |a, b| a.date <=> b.date }
  end    
end