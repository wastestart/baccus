class AddHasHelperNumbersToPlanOccurrence < ActiveRecord::Migration[7.0]
  def change
    add_column :plan_occurrences, :has_helper_numbers, :boolean, default: false

    PlanOccurrence.all.each do |plan_occurrence|
      plan_occurrence.has_helper_numbers = plan_occurrence.count_of_helpers >= plan_occurrence.helper_number
      plan_occurrence.save
    end    
  end
end
