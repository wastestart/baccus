class EmployeeEntitlementPeriod < ApplicationRecord
  has_paper_trail
  belongs_to :employee
  belongs_to :entitlement_period
  has_many :employee_entitlement_period_extras, dependent: :destroy
  accepts_nested_attributes_for :employee_entitlement_period_extras, allow_destroy: true

  before_save :set_annual_holiday_entitlement

  def self.exportable_attributes
    super + ["remaining_days", "extra_days"]
  end

  def remaining_days
    return 0 if annual_holiday_entitlement.nil?

    annual_holiday_entitlement - used_days.to_d
  end

  ransacker :remaining_days do |r|
    Arel::Nodes::SqlLiteral.new("(COALESCE(employee_entitlement_periods.annual_holiday_entitlement, 0) - COALESCE(employee_entitlement_periods.used_days, 0))")
  end

  def extra_days
    return 0 if annual_holiday_entitlement.nil? || contract_holiday_days.nil?

    annual_holiday_entitlement - contract_holiday_days - carried_forward.to_d
  end

  def zero_used_days
    update(used_days: 0)
  end

  def holidays
    employee.holidays.active.where("start_date BETWEEN ? AND ? OR end_date BETWEEN ? AND ?", entitlement_period.start_date, entitlement_period.end_date, entitlement_period.start_date, entitlement_period.end_date).order(start_date: :desc)
  end

  private

  def set_annual_holiday_entitlement
    self.annual_holiday_entitlement = carried_forward.to_d + contract_holiday_days.to_d + employee_entitlement_period_extras.select { |ex| ex._destroy == false }.sum(&:days).to_d
  end
end
