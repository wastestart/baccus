class AddLocationToPlanOccurrence < ActiveRecord::Migration[7.0]
  def self.up
    add_reference :plan_occurrences, :location, null: true, foreign_key: true
    PlanOccurrence.all.each do |plan_occurrence|
      plan_occurrence.update(location_id: plan_occurrence.plan.location_id)
    end
  end

  def self.down
    remove_column :plan_occurrences, :location_id
  end
end
