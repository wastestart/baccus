class CreateAdjustmentReasons < ActiveRecord::Migration[7.0]
  def change
    create_table :adjustment_reasons do |t|
      t.string :description
      t.references :adjustment_type, null: false, foreign_key: true
      t.decimal :amount, precision: 10, scale: 2
      t.boolean :active, default: true

      t.timestamps
    end
  end
end
