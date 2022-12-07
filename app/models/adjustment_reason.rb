class AdjustmentReason < ApplicationRecord
  belongs_to :adjustment_type

  validates :description, presence: true
  validates :amount, presence: true
end
