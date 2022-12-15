class AddIndexesToPlanOccurrenceSchedules < ActiveRecord::Migration[7.0]
  def change
    add_index :plan_occurrences, :date
    add_index :schedules, :date
  end
end
