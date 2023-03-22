class DutyType < ApplicationRecord
  has_paper_trail
  validates :description, presence: true, uniqueness: true

  def display_payroll_groups
    PayrollGroup.where(id: payroll_groups).order(:description).pluck(:description).join(", ")
  end
end
