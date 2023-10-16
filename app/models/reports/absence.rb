class Reports::Absence < Reports::Base
  attr_accessor :id, :payroll_no, :name, :location, :role, :absence_type, :start_date, :start_half_day, :end_date, :end_half_day, :first_name, :last_name, :agency, :active,
    :employment_start_date, :employment_end_date, :contract_holiday_days, :extra_days, :carried_forward, :annual_holiday_entitlement, :used_days, :remaining_days

  def self.run(params, preview = false)
    start_date = params[:report_parameters][:start_date].to_date
    end_date = params[:report_parameters][:end_date].to_date
    param_include_agency = self.param_include_agency(params)
    query = PlannedAbsence.eager_load(:duty_type, employee: [:location, :employee_role]).where("start_date >= ? AND start_date <= ?", start_date, end_date).where(active: true)
    query = query.where("employees.location_id = ?", params[:report_parameters][:location_id]) if params[:report_parameters][:location_id].present?
    query = query.where("employees.location_id IN (?)", Current.user.restricted_locations) if Current.user.has_restricted_locations?
    query = query.where("employees.agency = false") unless param_include_agency
    query = query.order(:start_date)

    entitlement_period = EntitlementPeriod.where("start_date <= ? AND end_date >= ?", start_date, start_date).first
    employee_entitlement_periods = EmployeeEntitlementPeriod.includes(:employee_entitlement_period_extras).where(entitlement_period_id: entitlement_period&.id).where(employee_id: query.pluck(:employee_id))

    rows = []
    query = query.limit(100) if preview
    query.each do |absence|
      employee_entitlement_period = employee_entitlement_periods.find { |eep| eep.employee_id == absence.employee_id }
      rows << Reports::Absence.new(id: absence.id,
        payroll_no: absence.employee.payroll_no,
        name: absence.employee.name,
        first_name: absence.employee.first_name,
        last_name: absence.employee.last_name,
        location: absence.employee.location&.name,
        role: absence.employee.employee_role&.description,
        absence_type: absence.duty_type.description,
        start_date: absence.start_date.strftime("%d/%m/%Y"),
        start_half_day: absence.start_half_day,
        end_date: absence.end_date.strftime("%d/%m/%Y"),
        end_half_day: absence.end_half_day,
        agency: absence.employee.agency,
        active: absence.employee.active,
        employment_start_date: absence.employee.employment_start_date&.strftime("%d/%m/%Y"),
        employment_end_date: absence.employee.employment_end_date&.strftime("%d/%m/%Y"),
        contract_holiday_days: employee_entitlement_period&.contract_holiday_days,
        extra_days: employee_entitlement_period&.extra_days,
        carried_forward: employee_entitlement_period&.carried_forward,
        annual_holiday_entitlement: employee_entitlement_period&.annual_holiday_entitlement,
        used_days: employee_entitlement_period&.used_days,
        remaining_days: employee_entitlement_period&.remaining_days)
    end
    rows
  end
end
