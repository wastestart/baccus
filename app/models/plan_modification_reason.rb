class PlanModificationReason < ApplicationRecord
  has_paper_trail
  validates :description, presence: true, uniqueness: true
end
