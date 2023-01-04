class Reports::EmployeePayrollSummary
  attr_accessor :id, :name, :payroll_no, :total_hours, :number_of_adjustments, :total_adjustments

  def initialize(id:, name:, payroll_no: nil, total_hours: nil, number_of_adjustments: nil, total_adjustments: nil)
    @id = id
    @name = name
    @payroll_no = payroll_no
    @total_hours = total_hours
    @number_of_adjustments = number_of_adjustments
    @total_adjustments = total_adjustments
  end
end