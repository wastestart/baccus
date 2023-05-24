class AddHalfDaysToPlannedAbsence < ActiveRecord::Migration[7.0]
  def change
    add_column :planned_absences, :start_half_day, :boolean, default: false
    add_column :planned_absences, :end_half_day, :boolean, default: false
  end
end
