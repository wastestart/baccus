class Reports::EmployeeTimeLog
  attr_accessor :id, :employee_id, :date, :name, :payroll_no, :schedule, :role, :duty, :start_time, :end_time, :hours_worked, :day_of_week, :public_holiday

  def initialize(id:, employee_id:, date:, name:, payroll_no: nil, schedule: nil, role: nil, duty: nil, start_time: nil, end_time: nil, hours_worked: nil, day_of_week: nil, public_holiday: nil)
    @id = id
    @employee_id = employee_id
    @date = date
    @name = name
    @payroll_no = payroll_no
    @schedule = schedule
    @role = role
    @duty = duty
    @start_time = start_time
    @end_time = end_time
    @hours_worked = hours_worked
    @day_of_week = day_of_week
    @public_holiday = public_holiday
  end

  def self.run(params)
    param_year = params[:date][:year].to_i
    param_month = params[:date][:month].to_i
    time_logs = []
    public_holidays = PublicHoliday.where("extract(year from date) = ? AND extract(month from date) = ? AND active = true", param_year, param_month)
    TimeLogEntry.joins(:time_log).eager_load(:employee, :schedule, :employee_role, :duty_type).where("extract(year from time_logs.date) = ? AND extract(month from time_logs.date) = ?", param_year, param_month).order("time_logs.date").each do |time_log_entry|
      public_holiday = public_holidays.find { |ph| ph.date == time_log_entry.time_log.date }
      time_logs << Reports::EmployeeTimeLog.new(id: time_log_entry.id, 
                                                employee_id: time_log_entry.employee_id, 
                                                date: time_log_entry.time_log.date.strftime("%d/%m/%Y"), 
                                                day_of_week: time_log_entry.time_log.date.strftime("%A"),
                                                name: time_log_entry.employee.name, 
                                                payroll_no: time_log_entry.employee.payroll_no, 
                                                schedule: time_log_entry.schedule&.name, 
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