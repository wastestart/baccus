class Reports::EmployeeTimeLog < Reports::Base
  attr_accessor :id, :employee_id, :date, :name, :payroll_no, :schedule, :location, :role, :duty, :start_time, :end_time, :hours_worked, :day_of_week, :public_holiday

  def self.run(params, preview = false)
    param_year = self.param_year(params)
    param_month = self.param_month(params)
    param_location = self.param_location(params)
    time_logs = []
    public_holidays = PublicHoliday.where("extract(year from date) = ? AND extract(month from date) = ? AND active = true", param_year, param_month)
    query = TimeLogEntry.joins(:time_log).eager_load(:schedule, :employee_role, :duty_type, employee: :location).where("extract(year from time_logs.date) = ? AND extract(month from time_logs.date) = ?", param_year, param_month)
    query = query.where("employees.location_id = ?", param_location.id) if param_location.present?
    query = query.limit(300) if preview
    query.order("time_logs.date").each do |time_log_entry|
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
    time_logs
  end    
end