class Reports::EmployeePayrollSummary
  attr_accessor :id, :name, :payroll_no, :total_hours, :number_of_adjustments, :total_adjustments, :total_weekday_hours, :total_saturday_hours, :total_sunday_hours, :total_public_holiday_hours

  def initialize(id:, name:, payroll_no: nil, total_hours: nil, number_of_adjustments: nil, total_adjustments: nil, total_weekday_hours: nil, total_saturday_hours: nil, total_sunday_hours: nil, total_public_holiday_hours: nil)
    @id = id
    @name = name
    @payroll_no = payroll_no
    @total_weekday_hours = total_weekday_hours
    @total_saturday_hours = total_saturday_hours
    @total_sunday_hours = total_sunday_hours
    @total_hours = total_hours
    @number_of_adjustments = number_of_adjustments
    @total_adjustments = total_adjustments
    @total_public_holiday_hours = total_public_holiday_hours
  end
end