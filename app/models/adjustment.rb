class Adjustment < ApplicationRecord
  has_paper_trail
  belongs_to :employee
  belongs_to :adjustment_reason

  validates :employee, presence: true
  validates :adjustment_reason, presence: true
  validates :date, presence: true
  validates :amount, presence: true
end
