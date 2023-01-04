class CreateAdjustments < ActiveRecord::Migration[7.0]
  def change
    create_table :adjustments do |t|
      t.references :employee, null: false, foreign_key: true
      t.references :adjustment_reason, null: false, foreign_key: true
      t.date :date
      t.decimal :amount, precision: 10, scale: 2
      t.text :details
      t.string :spoke_to

      t.timestamps
    end
  end
end
