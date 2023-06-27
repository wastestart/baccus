class EmployeeHolidayCheck
  include ActiveModel::Model
  attr_accessor :id, :employee_id, :period, :remaining_days, :proposed_used_days, :proposed_remaining_days

  def self.check(employee, start_date, end_date, start_half_day = false, end_half_day = false)
    holiday_duty_type = DutyType.where(holiday_entitlement: true, active: true).first
    holiday_days_per_entitlement_periods = PlannedAbsence.new(start_date: start_date, start_half_day: start_half_day, end_date: end_date, end_half_day: end_half_day, active: true, duty_type: holiday_duty_type, employee: employee).holiday_days_per_entitlement_period

    rows = []
    holiday_days_per_entitlement_periods.each do |holiday_days_per_entitlement_period|
      employee_entitlement_period = EmployeeEntitlementPeriod.find_by(employee: employee, entitlement_period_id: holiday_days_per_entitlement_period[:entitlement_period_id])
      next if employee_entitlement_period.nil?

      rows << EmployeeHolidayCheck.new(id: employee_entitlement_period.id,
        employee_id: employee.id,
        period: employee_entitlement_period.entitlement_period.description,
        remaining_days: employee_entitlement_period.remaining_days,
        proposed_used_days: holiday_days_per_entitlement_period[:days],
        proposed_remaining_days: employee_entitlement_period.remaining_days - holiday_days_per_entitlement_period[:days])
    end
    rows
  end
end
