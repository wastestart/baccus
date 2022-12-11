class PlanModificationReason < ApplicationRecord
  validates :description, presence: true, uniqueness: true
end
