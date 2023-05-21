class AddContractHolidayDaysToEmployee < ActiveRecord::Migration[7.0]
  def change
    add_column :employees, :contract_holiday_days, :decimal, precision: 5, scale: 2
  end
end
