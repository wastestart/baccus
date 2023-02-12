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
end