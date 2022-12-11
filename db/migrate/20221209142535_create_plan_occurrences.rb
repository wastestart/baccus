class CreatePlanOccurrences < ActiveRecord::Migration[7.0]
  def change
    create_table :plan_occurrences do |t|
      t.references :vehicle, null: true, foreign_key: true
      t.references :driver, null: true, foreign_key: { to_table: :employees}
      t.references :helper_a, null: true, foreign_key: { to_table: :employees}
      t.references :helper_b, null: true, foreign_key: { to_table: :employees}
      t.references :helper_c, null: true, foreign_key: { to_table: :employees}
      t.boolean :active, default: true
      t.date :date, null: false
      t.references :plan, null: true, foreign_key: true
      t.string :notes
      t.boolean :adhoc, default: false
      t.string :name

      t.timestamps
    end
  end
end
