class CreatePlannedAbsences < ActiveRecord::Migration[7.0]
  def change
    create_table :planned_absences do |t|
      t.references :employee, null: false, foreign_key: true
      t.references :duty_type, null: false, foreign_key: true
      t.date :start, null: false, index: true
      t.date :end, null: false, index: true
      t.string :notes
      t.boolean :active, null: false, default: true

      t.timestamps
    end
  end
end
