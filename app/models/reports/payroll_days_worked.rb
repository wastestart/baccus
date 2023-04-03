class Reports::PayrollDaysWorked
  attr_accessor :first_date, :last_date, :employee_time_log_days

  def initialize(year, month)
    @first_date = Date.new(year, month, 1)
    @last_date = first_date.end_of_month
    @employee_time_log_days = EmployeeTimeLogDaySummary.where(date: @first_date..@last_date).select("employee_id, SUM(workday) AS workday_count, SUM(saturday) AS saturday_count, SUM(sunday) AS sunday_count, SUM(public_holiday) AS public_holiday_count").group(:employee_id)
  end

  def days_worked(employee)
    @employee_time_log_days.select { |etl| etl.employee_id == employee.id }.first&.workday_count
  end

  def days_worked_saturday(employee)
    @employee_time_log_days.select { |etl| etl.employee_id == employee.id }.first&.saturday_count
  end

  def days_worked_sunday(employee)
    @employee_time_log_days.select { |etl| etl.employee_id == employee.id }.first&.sunday_count
  end

  def days_worked_public_holiday(employee)
    @employee_time_log_days.select { |etl| etl.employee_id == employee.id }.first&.public_holiday_count
  end
end
