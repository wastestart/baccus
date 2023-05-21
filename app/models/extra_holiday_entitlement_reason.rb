class ExtraHolidayEntitlementReason < ApplicationRecord
  has_paper_trail
  validates :description, presence: true, uniqueness: true

  validates :default_days, decimal_or_half: true, allow_nil: true
end
