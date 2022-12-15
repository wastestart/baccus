class CreatePlanOccurrenceExceptions < ActiveRecord::Migration[7.0]
  def change
    create_table :plan_occurrence_exceptions do |t|
      t.references :plan_occurrence, null: false, foreign_key: true
      t.references :planned_absence, null: false, foreign_key: true

      t.timestamps
    end
  end
end
