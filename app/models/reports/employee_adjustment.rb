class Reports::EmployeeAdjustment
  attr_accessor :id, :employee_id, :date, :name, :payroll_no, :type, :reason, :amount, :spoke_to, :details

  def initialize(id:, employee_id:, date:, name:, payroll_no: nil, type: nil, reason: nil, amount: nil, spoke_to: nil, details: nil)
    @id = id
    @employee_id = employee_id
    @date = date
    @name = name
    @payroll_no = payroll_no
    @type = type
    @reason = reason
    @amount = amount
    @spoke_to = spoke_to
    @details = details
  end
end