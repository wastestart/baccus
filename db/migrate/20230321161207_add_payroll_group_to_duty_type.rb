class AddPayrollGroupToDutyType < ActiveRecord::Migration[7.0]
  def change
    add_column :duty_types, :payroll_groups, :integer, array: true, default: []
  end
end
