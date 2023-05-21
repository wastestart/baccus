class ChangeAnnualHolidayEntitlement < ActiveRecord::Migration[7.0]
  def up
    change_column :employees, :annual_holiday_entitlement, :decimal, precision: 5, scale: 2
  end

  def down
    change_column :employees, :annual_holiday_entitlement, :integer
  end
end
