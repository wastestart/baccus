class AddAnnualHolidayEntitlementToEmployees < ActiveRecord::Migration[7.0]
  def change
    add_column :employees, :annual_holiday_entitlement, :integer
  end
end
