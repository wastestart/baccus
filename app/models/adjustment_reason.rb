class AdjustmentReason < ApplicationRecord
  has_paper_trail
  belongs_to :adjustment_type

  validates :description, presence: true
  validates :amount, presence: true
end
