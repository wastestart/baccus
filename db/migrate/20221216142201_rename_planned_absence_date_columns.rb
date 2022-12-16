class RenamePlannedAbsenceDateColumns < ActiveRecord::Migration[7.0]
  def change
    rename_column :planned_absences, :start, :start_date
    rename_column :planned_absences, :end, :end_date    
  end
end
