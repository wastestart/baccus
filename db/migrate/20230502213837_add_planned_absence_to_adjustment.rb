class AddPlannedAbsenceToAdjustment < ActiveRecord::Migration[7.0]
  def change
    add_reference :adjustments, :planned_absence, null: true, foreign_key: true
  end
end
