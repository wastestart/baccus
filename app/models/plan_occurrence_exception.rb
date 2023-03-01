class PlanOccurrenceException < ApplicationRecord
  belongs_to :plan_occurrence
  counter_culture :plan_occurrence
  belongs_to :planned_absence
end
