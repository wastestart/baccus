class EntitlementPeriod < ApplicationRecord
  has_paper_trail
  validates :start_date, presence: true
  validates :end_date, presence: true
end
