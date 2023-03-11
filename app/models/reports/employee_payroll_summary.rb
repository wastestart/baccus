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

  def self.run(params)
    param_year = params[:date][:year].to_i
    param_month = params[:date][:month].to_i
    employee_payroll_summaries = []
    Employee.where(active: true).each do |employee|
      hours_summary = employee.hours_summary(param_year, param_month)
      adjustment_summary = employee.adjustment_summary(param_year, param_month)
      employee_payroll_summaries << Reports::EmployeePayrollSummary.new(id: employee.id, 
                                                                        name: employee.name, 
                                                                        payroll_no: employee.payroll_no, 
                                                                        total_hours: hours_summary&.total_hours,
                                                                        total_weekday_hours: hours_summary&.total_weekday_hours,
                                                                        total_saturday_hours: hours_summary&.total_saturday_hours,
                                                                        total_sunday_hours: hours_summary&.total_sunday_hours, 
                                                                        total_public_holiday_hours: hours_summary&.total_public_holiday_hours,
                                                                        number_of_adjustments: adjustment_summary&.number_of_adjustments, 
                                                                        total_adjustments: adjustment_summary&.total_adjustments)
    end
    employee_payroll_summaries
  end
end