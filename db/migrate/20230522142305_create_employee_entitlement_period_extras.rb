class CreateEmployeeEntitlementPeriodExtras < ActiveRecord::Migration[7.0]
  def change
    create_table :employee_entitlement_period_extras do |t|
      t.references :employee_entitlement_period, null: false, foreign_key: true, index: {name: 'ix_employee_period_extras_on_employee_entitlement_period' }
      t.references :extra_holiday_entitlement_reason, null: false, foreign_key: true, index: { name: 'ix_employee_period_extra_on_extra_holiday_entitlement_reasons' }
      t.decimal :days, precision: 5, scale: 2
      t.string :notes

      t.timestamps
    end
  end
end
