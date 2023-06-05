class CreateHolidayWarnLevels < ActiveRecord::Migration[7.0]
  def change
    create_table :holiday_warn_levels do |t|
      t.references :location, null: false, foreign_key: true
      t.references :employee_role, null: false, foreign_key: true
      t.integer :warn_level
      t.integer :stop_level
      t.boolean :overridable, default: false
      t.boolean :active, default: true

      t.timestamps
    end
  end
end
