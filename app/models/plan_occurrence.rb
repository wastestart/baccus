class PlanOccurrence < ApplicationRecord
  belongs_to :vehicle, optional: true
  belongs_to :driver, class_name: "Employee", optional: true
  belongs_to :helper_a, class_name: "Employee", optional: true
  belongs_to :helper_b, class_name: "Employee", optional: true
  belongs_to :helper_c, class_name: "Employee", optional: true
  belongs_to :plan, optional: true


  def display_name
    plan&.name || name
  end

  def waste_type
    waste_type = "Adhoc"
    waste_type = plan.waste_type&.description if plan
    waste_type    
  end
end
