class Reports::EmployeeSubsistenceDays
  attr_reader :employee, :first_date, :last_date, :subsistence_days, :subsistence_days_count

  def initialize(employee, year, month)
    @employee = employee
    @first_date = Date.new(year, month, 1)
    @last_date = first_date.end_of_month
    @subsistence_days = TimeLogEntry.joins(:employee, :time_log).select("time_logs.date").where("time_logs.date BETWEEN ? AND ?", @first_date, @last_date).where("employees.employment_end_date IS NULL OR employees.employment_end_date >= time_logs.date").where(employee_id: @employee.id).group("time_log_entries.employee_id , time_logs.date").having("SUM(time_log_entries.hours_worked) >= 5")
    @subsistence_days_count = @subsistence_days.length
  end
end
