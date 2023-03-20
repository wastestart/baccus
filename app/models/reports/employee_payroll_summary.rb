class Reports::EmployeePayrollSummary < Reports::Base
  attr_accessor :id, :name, :payroll_no, :total_hours, :location, :role, :number_of_adjustments, :total_adjustments, :total_weekday_hours, :total_saturday_hours, :total_sunday_hours, :total_public_holiday_hours

  def self.run(params)
    param_year = self.param_year(params)
    param_month = self.param_month(params)
    param_location = self.param_location(params)
    employee_payroll_summaries = []
    query = Employee.eager_load(:location, :employee_role).where(active: true)
    query = query.where(location_id: param_location.id) if param_location.present?
    query.each do |employee|
      hours_summary = employee.hours_summary(param_year, param_month)
      adjustment_summary = employee.adjustment_summary(param_year, param_month)
      employee_payroll_summaries << Reports::EmployeePayrollSummary.new(id: employee.id, 
                                                                        name: employee.name, 
                                                                        payroll_no: employee.payroll_no, 
                                                                        location: employee.location&.name,
                                                                        role: employee.employee_role&.description,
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