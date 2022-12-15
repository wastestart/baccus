class AddPlanOccurrenceExceptionsCountToPlanOccurrences < ActiveRecord::Migration[7.0]
  def self.up
    add_column :plan_occurrences, :plan_occurrence_exceptions_count, :integer, null: false, default: 0
  end

  def self.down
    remove_column :plan_occurrences, :plan_occurrence_exceptions_count
  end
end
