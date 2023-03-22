class CreatePayrollGroups < ActiveRecord::Migration[7.0]
  def change
    create_table :payroll_groups do |t|
      t.string :description
      t.boolean :active, default: true

      t.timestamps
    end
  end
end
