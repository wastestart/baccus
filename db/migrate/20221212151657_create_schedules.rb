class CreateSchedules < ActiveRecord::Migration[7.0]
  def change
    create_table :schedules do |t|
      t.references :plan_occurrence, null: true, foreign_key: true
      t.references :vehicle, null: true, foreign_key: true
      t.references :driver, null: true, foreign_key: { to_table: :employees}
      t.references :helper_a, null: true, foreign_key: { to_table: :employees}
      t.references :helper_b, null: true, foreign_key: { to_table: :employees}
      t.references :helper_c, null: true, foreign_key: { to_table: :employees}
      t.date :date
      t.string :notes
      t.boolean :active, default: true
      t.boolean :adhoc, default: false
      t.string :name
      t.references :plan_modification_reason, null: true, foreign_key: true

      t.timestamps
    end
  end
end
