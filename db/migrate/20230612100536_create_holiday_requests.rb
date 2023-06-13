class CreateHolidayRequests < ActiveRecord::Migration[7.0]
  def change
    create_table :holiday_requests do |t|
      t.references :employee, null: false, foreign_key: true
      t.references :duty_type, null: false, foreign_key: true
      t.references :holiday_request_status, null: false, foreign_key: true
      t.date :start_date
      t.date :end_date
      t.boolean :start_half_day, default: false
      t.boolean :end_half_day, default: false
      t.string :employee_notes
      t.string :supervisor_notes
      t.string :declined_notes
      t.references :planned_absence, null: true, foreign_key: true

      t.timestamps
    end
  end
end
