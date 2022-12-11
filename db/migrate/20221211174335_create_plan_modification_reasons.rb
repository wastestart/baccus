class CreatePlanModificationReasons < ActiveRecord::Migration[7.0]
  def change
    create_table :plan_modification_reasons do |t|
      t.string :description
      t.boolean :overrideable, default: false
      t.boolean :active, default: true

      t.timestamps
    end
  end
end
