class PlanOccurrence < ApplicationRecord
  belongs_to :vehicle, optional: true
  belongs_to :driver, class_name: "Employee", optional: true
  belongs_to :helper_a, class_name: "Employee", optional: true
  belongs_to :helper_b, class_name: "Employee", optional: true
  belongs_to :helper_c, class_name: "Employee", optional: true
  belongs_to :plan, optional: true
  belongs_to :plan_modification_reason, optional: true

  has_one :schedule, dependent: :destroy

  validates :date, presence: true

  def modified?
    return false if plan.nil?

    plan.vehicle != vehicle ||
    plan.driver != driver ||
    plan.helper_a != helper_a ||
    plan.helper_b != helper_b ||
    plan.helper_c != helper_c
  end

  def display_name
    plan&.name || name
  end

  def waste_type
    if plan
      plan.waste_type&.description
    else
      "Adhoc"
    end  
  end
end
