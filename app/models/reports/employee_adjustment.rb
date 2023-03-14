class Reports::EmployeeAdjustment
  include ActiveModel::Model
  attr_accessor :id, :employee_id, :date, :name, :payroll_no, :type, :reason, :amount, :spoke_to, :details

  def self.run(params)
    param_year = params[:date][:year].to_i
    param_month = params[:date][:month].to_i
    adjustments = []
    Adjustment.joins(:employee).where("adjustments.amount != 0").where("extract(year from adjustments.date) = ? AND extract(month from adjustments.date) = ?", param_year, param_month).order("adjustments.date").each do |adjustment|
      adjustments << Reports::EmployeeAdjustment.new(id: adjustment.id, 
                                                    employee_id: adjustment.employee_id, 
                                                    date: adjustment.date.strftime("%d/%m/%Y"), 
                                                    name: adjustment.employee.name, 
                                                    payroll_no: adjustment.employee.payroll_no, 
                                                    type: adjustment.adjustment_reason.adjustment_type.description,
                                                    reason: adjustment.adjustment_reason.description, 
                                                    amount: adjustment.amount,
                                                    spoke_to: adjustment.spoke_to,
                                                    details: adjustment.details)
    end
    adjustments
  end
end