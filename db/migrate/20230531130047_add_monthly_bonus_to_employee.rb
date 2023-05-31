class AddMonthlyBonusToEmployee < ActiveRecord::Migration[7.0]
  def change
    add_column :employees, :monthly_bonus, :decimal, precision: 10, scale: 2
  end
end
