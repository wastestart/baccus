class EmployeeExtraEntitlement < ApplicationRecord
  has_paper_trail
  belongs_to :employee
  belongs_to :extra_holiday_entitlement_reason

  validates :days, decimal_or_half: true, allow_nil: true
end
