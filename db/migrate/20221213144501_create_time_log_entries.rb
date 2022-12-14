class CreateTimeLogEntries < ActiveRecord::Migration[7.0]
  def change
    create_table :time_log_entries do |t|
      t.references :time_log, null: false, foreign_key: true
      t.references :schedule, null: true, foreign_key: true
      t.references :employee, null: false, foreign_key: true
      t.datetime :start_time
      t.datetime :end_time
      t.references :employee_role, null: true, foreign_key: true
      t.references :duty_type, null: true, foreign_key: true
      t.decimal :hours_worked, precision: 5, scale: 2
      t.boolean :complete, default: false

      t.timestamps
    end
  end
end
