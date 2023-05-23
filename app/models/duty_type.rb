class DutyType < ApplicationRecord
  has_paper_trail
  validates :description, presence: true, uniqueness: true
  belongs_to :default_adjustment_reason, class_name: "AdjustmentReason", optional: true

  after_commit :schedule_update_employee_entitlement_used_days, on: [:update]

  def display_payroll_groups
    PayrollGroup.where(id: payroll_groups).order(:description).pluck(:description).join(", ")
  end

  private 

  def schedule_update_employee_entitlement_used_days
    UpdateEmployeeEntitlementUsedDaysJob.perform_later
  end
end
