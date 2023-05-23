class EmployeeEntitlementPeriodExtra < ApplicationRecord
  has_paper_trail
  belongs_to :employee_entitlement_period
  belongs_to :extra_holiday_entitlement_reason

  validates :days, decimal_or_half: true, presence: true
end
