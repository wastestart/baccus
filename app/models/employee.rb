class Employee < ApplicationRecord
  has_paper_trail
  belongs_to :location, optional: false
  belongs_to :employee_role, optional: false
  has_many :planned_absences, dependent: :restrict_with_error
  has_many :holidays, dependent: :restrict_with_error
  has_many :holiday_requests, dependent: :restrict_with_error
  has_many :adjustments, dependent: :restrict_with_error
  has_many :time_log_entries, dependent: :restrict_with_error
  has_many :employee_extra_entitlements, dependent: :destroy
  has_many :employee_entitlement_periods, dependent: :destroy
  accepts_nested_attributes_for :employee_extra_entitlements, allow_destroy: true

  has_person_name
  validates :name, presence: true

  before_save :compact_restricted_route_types
  before_save :set_annual_holiday_entitlement
  after_commit :schedule_update_employee_entitlement_used_days, on: [:update]

  delegate :description, to: :employee_role, prefix: true, allow_nil: true
  delegate :name, to: :location, prefix: true, allow_nil: true

  def self.exportable_attributes
    super + ["name", "extra_entitlement_days"]
  end

  def self.exportable_key_attributes
    super + ["payroll_no"]
  end

  def restricted_route_type_descriptions
    RouteType.where(id: restricted_route_types).pluck(:description).join(", ")
  end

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
    (Date.new(year, month, 1)..Date.new(year, month, -1)).count { |d| (1..workdays_in_week).cover?(d.wday) }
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

  def current_employee_entitlement_period
    current_employee_entitlement_period = employee_entitlement_periods.joins(:entitlement_period).where("entitlement_periods.start_date <= :date AND entitlement_periods.end_date >= :date", date: Time.zone.today).first
    return current_employee_entitlement_period if current_employee_entitlement_period

    employee_entitlement_periods.includes(:entitlement_period).order("entitlement_periods.start_date DESC").first
  end

  def create_entitlement_period(entitlement_period_id)
    entitlement_period = EntitlementPeriod.find(entitlement_period_id)
    return if employment_start_date && entitlement_period.end_date < employment_start_date

    EmployeeEntitlementPeriod.find_or_create_by(employee_id: id, entitlement_period_id: entitlement_period_id) do |eep|
      eep.contract_holiday_days = prorated_contract_days(entitlement_period)
      eep.used_days = 0

      employee_extra_entitlements.each do |eee|
        eep.employee_entitlement_period_extras.build(extra_holiday_entitlement_reason_id: eee.extra_holiday_entitlement_reason_id, days: eee.days, notes: eee.notes)
      end
    end
    schedule_update_employee_entitlement_used_days
  end

  def update_entitlement_period_carry_over(entitlement_period_id)
    eep = EmployeeEntitlementPeriod.find_by(employee_id: id, entitlement_period_id: entitlement_period_id)
    return unless eep.present?

    previous_eep = EmployeeEntitlementPeriod.find_by(employee_id: id, entitlement_period_id: EntitlementPeriod.where("start_date < ?", eep.entitlement_period.start_date).order(start_date: :desc).first&.id)
    if previous_eep.present?
      eep.carried_forward = previous_eep.remaining_days
      eep.save
      schedule_update_employee_entitlement_used_days
    end
  end

  def calculate_entitlement_period_used_days
    period_days = []
    # Each absence could span multiple entitlement periods
    # For each entitlement period, calculate the number of days used
    planned_absences.each do |abs|
      holidays_per_period = abs.holiday_days_per_entitlement_period
      holidays_per_period.each do |entitlement_period_days|
        period_day = period_days.find { |obj| obj[:entitlement_period_id] == entitlement_period_days[:entitlement_period_id] }
        if period_day.present?
          period_day[:days] += entitlement_period_days[:days]
        else
          period_days << entitlement_period_days
        end
      end
    end

    # Update the used days for each entitlement period we found
    period_days.each do |pd|
      eep = employee_entitlement_periods.find_by(entitlement_period_id: pd[:entitlement_period_id])
      next unless eep.present?

      eep.used_days = pd[:days]
      eep.save
    end
  end

  private

  def compact_restricted_route_types
    self.restricted_route_types = restricted_route_types.compact.uniq
  end

  def set_annual_holiday_entitlement
    self.annual_holiday_entitlement = contract_holiday_days.to_d + employee_extra_entitlements.select { |ex| ex._destroy == false }.sum(&:days).to_d
  end

  def schedule_update_employee_entitlement_used_days
    CalculateEmployeeEntitlementUsedDaysJob.perform_later(id)
  end

  def prorated_contract_days(entitlement_period)
    prorate_percentage = entitlement_period.prorate_percentage(employment_start_date)
    ((contract_holiday_days.to_d * prorate_percentage.to_d / 100) * 2.0).round / 2.0 # Round to nearest 0.5
  end
end
