class Reports::EmployeeAbsence < Reports::Base
  attr_accessor :id, :employee_id, :start_date, :end_date, :name, :payroll_no, :location, :role, :type, :notes

  def self.run(params)
    param_year = self.param_year(params)
    param_month = self.param_month(params)
    param_location = self.param_location(params)
    param_include_agency = self.param_include_agency(params)
    view_start = Date.new(param_year, param_month, 1)
    view_end = view_start.end_of_month
    absences = []
    query = PlannedAbsence.eager_load(employee: [:employee_role, :location]).where(active: true).where("start_date <= ? AND end_date >= ?", view_end, view_start)
    query = query.where("employees.location_id = ?", param_location.id) if param_location.present?
    query = query.where("employees.agency = false") unless param_include_agency
    query.order("planned_absences.start_date").each do |absence|
      next if absence.employee.employment_end_date.present? && absence.employee.employment_end_date < absence.start_date
      absences << Reports::EmployeeAbsence.new(id: absence.id, 
                                               employee_id: absence.employee_id, 
                                               start_date: absence.start_date.strftime("%d/%m/%Y"), 
                                               end_date: absence.end_date.strftime("%d/%m/%Y"),                                               
                                               name: absence.employee.name, 
                                               payroll_no: absence.employee.payroll_no, 
                                               location: absence.employee.location&.name,
                                               role: absence.employee.employee_role&.description,
                                               type: absence.duty_type.description,
                                               notes: absence.notes
                                              )
    end
    absences
  end
end