class Employee < ApplicationRecord
  has_paper_trail
  belongs_to :location, optional: true
  belongs_to :employee_role, optional: true
  has_many :planned_absences, dependent: :destroy
  has_many :adjustments, dependent: :destroy
  has_many :time_log_entries, dependent: :destroy
  has_many :employee_extra_entitlements, dependent: :destroy
  has_many :employee_entitlement_periods, dependent: :destroy
  accepts_nested_attributes_for :employee_extra_entitlements, allow_destroy: true

  has_person_name
  validates :name, presence: true

  before_save :set_annual_holiday_entitlement

  def workdays_in_week
    include_saturday_as_workday ? 6 : 5
  end

  def hours_summary(year, month)
    EmployeeTimeLogsSummary.where(id: id, time_year: year, time_month: month).first
  end

  def adjustment_summary(year, month)
    EmployeeAdjustmentsSummary.where(id: id, adjustment_year: year, adjustment_month: month).first
  end

  def working_days_in_month(year, month)
    (Date.new(year, month, 1)..Date.new(year, month, -1)).count { |d| (1..workdays_in_week).include?(d.wday) }
  end

  def time_records_completed_in_month?(year, month)
    TimeLogEntry.joins(:time_log).where(employee_id: id, complete: false).where("time_logs.date >= ? AND time_logs.date <= ?", Date.new(year, month, 1), Date.new(year, month, -1)).empty?
  end

  def extra_entitlement_days
    employee_extra_entitlements.sum(&:days).to_d
  end

  def available_entitlement_periods
    EntitlementPeriod.where.not(id: employee_entitlement_periods.pluck(:entitlement_period_id))
  end

  def create_entitlement_period(entitlement_period_id)
    EmployeeEntitlementPeriod.find_or_create_by(employee_id: id, entitlement_period_id: entitlement_period_id) do |eep|
      eep.contract_holiday_days = contract_holiday_days
      eep.used_days = 0

      employee_extra_entitlements.each do |eee|
        eep.employee_entitlement_period_extras.build(extra_holiday_entitlement_reason_id: eee.extra_holiday_entitlement_reason_id, days: eee.days, notes: eee.notes)
      end
      
      previous_eep = EmployeeEntitlementPeriod.find_by(employee_id: id, entitlement_period_id: EntitlementPeriod.where("start_date < ?", eep.entitlement_period.start_date).order(start_date: :desc).first&.id)
      eep.carried_forward = previous_eep.remaining_days if previous_eep.present?
    end
  end

  private 

  def set_annual_holiday_entitlement
    self.annual_holiday_entitlement = contract_holiday_days.to_d + employee_extra_entitlements.select { |ex| ex._destroy == false }.sum(&:days).to_d
  end
end
