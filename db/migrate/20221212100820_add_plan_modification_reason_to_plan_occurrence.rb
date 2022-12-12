class AddPlanModificationReasonToPlanOccurrence < ActiveRecord::Migration[7.0]
  def change
    add_reference :plan_occurrences, :plan_modification_reason, null: true, foreign_key: true
  end
end
