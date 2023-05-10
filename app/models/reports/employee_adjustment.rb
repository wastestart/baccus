class Reports::EmployeeAdjustment < Reports::Base
  attr_accessor :id, :employee_id, :date, :name, :payroll_no, :location, :role, :type, :reason, :amount, :spoke_to, :details

  def self.run(params)
    param_year = self.param_year(params)
    param_month = self.param_month(params)
    param_location = self.param_location(params)
    param_include_agency = self.param_include_agency(params)
    adjustments = []
    query = Adjustment.eager_load(employee: [:employee_role, :location]).where("adjustments.amount != 0").where("extract(year from adjustments.date) = ? AND extract(month from adjustments.date) = ?", param_year, param_month)
    query = query.where("employees.location_id = ?", param_location.id) if param_location.present?
    query = query.where("employees.agency = false") unless param_include_agency
    query.order("adjustments.date").each do |adjustment|
      next if adjustment.employee.employment_end_date.present? && adjustment.employee.employment_end_date < adjustment.date      
      adjustments << Reports::EmployeeAdjustment.new(id: adjustment.id, 
                                                    employee_id: adjustment.employee_id, 
                                                    date: adjustment.date.strftime("%d/%m/%Y"), 
                                                    name: adjustment.employee.name, 
                                                    payroll_no: adjustment.employee.payroll_no, 
                                                    location: adjustment.employee.location&.name,
                                                    role: adjustment.employee.employee_role&.description,
                                                    type: adjustment.adjustment_reason.adjustment_type.description,
                                                    reason: adjustment.adjustment_reason.description, 
                                                    amount: adjustment.amount,
                                                    spoke_to: adjustment.spoke_to,
                                                    details: adjustment.details)
    end
    adjustments
  end
end