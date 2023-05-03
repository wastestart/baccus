class DutyType < ApplicationRecord
  has_paper_trail
  validates :description, presence: true, uniqueness: true
  belongs_to :default_adjustment_reason, class_name: "AdjustmentReason", optional: true

  def display_payroll_groups
    PayrollGroup.where(id: payroll_groups).order(:description).pluck(:description).join(", ")
  end
end
