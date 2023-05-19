class CreateExtraHolidayEntitlementReasons < ActiveRecord::Migration[7.0]
  def change
    create_table :extra_holiday_entitlement_reasons do |t|
      t.string :description
      t.integer :default_days
      t.boolean :active, default: true

      t.timestamps
    end
  end
end
