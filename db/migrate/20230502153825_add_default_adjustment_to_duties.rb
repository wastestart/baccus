class AddDefaultAdjustmentToDuties < ActiveRecord::Migration[7.0]
  def change
    add_reference :duty_types, :default_adjustment_reason, null: true, foreign_key: { to_table: :adjustment_reasons}
  end
end
