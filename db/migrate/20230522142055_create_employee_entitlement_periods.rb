class CreateEmployeeEntitlementPeriods < ActiveRecord::Migration[7.0]
  def change
    create_table :employee_entitlement_periods do |t|
      t.references :employee, null: false, foreign_key: true
      t.references :entitlement_period, null: false, foreign_key: true
      t.decimal :contract_holiday_days, precision: 5, scale: 2
      t.decimal :annual_holiday_entitlement, precision: 5, scale: 2
      t.decimal :used_days, precision: 5, scale: 2
      t.decimal :carried_forward, precision: 5, scale: 2

      t.timestamps
    end
  end
end
