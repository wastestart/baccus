class CreateEmployeeExtraEntitlements < ActiveRecord::Migration[7.0]
  def change
    create_table :employee_extra_entitlements do |t|
      t.references :employee, null: false, foreign_key: true
      t.references :extra_holiday_entitlement_reason, null: false, foreign_key: true, index: { name: 'index_employee_extra_on_extra_holiday_entitlement_reasons_id' }
      t.decimal :days, precision: 5, scale: 2
      t.string :notes
      t.boolean :active, default: true

      t.timestamps
    end
  end
end