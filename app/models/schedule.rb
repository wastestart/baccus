class Schedule < ApplicationRecord
  belongs_to :plan_occurrence, optional: true
  belongs_to :vehicle, optional: true
  belongs_to :driver, class_name: 'Employee', optional: true
  belongs_to :helper_a, class_name: 'Employee', optional: true
  belongs_to :helper_b, class_name: 'Employee', optional: true
  belongs_to :helper_c, class_name: 'Employee', optional: true
  belongs_to :plan_modification_reason, optional: true
  delegate :plan, to: :plan_occurrence, allow_nil: true

  validates :date, presence: true

  def display_name
    if plan_occurrence && plan_occurrence.plan
      plan_occurrence.plan.name
    else
      name
    end
  end

  def waste_type
    if plan_occurrence && plan_occurrence.plan
      plan_occurrence.plan.waste_type&.description
    else
      "Adhoc"
    end  
  end  
end
