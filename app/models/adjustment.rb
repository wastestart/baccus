class Adjustment < ApplicationRecord
  has_paper_trail
  belongs_to :employee
  belongs_to :adjustment_reason
  belongs_to :planned_absence, optional: true
  delegate :location, to: :employee, allow_nil: true, prefix: false

  validates :employee, presence: true
  validates :adjustment_reason, presence: true
  validates :date, presence: true
  validates :amount, presence: true
end
