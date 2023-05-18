class AddHolidayEntitlementToDutyTypes < ActiveRecord::Migration[7.0]
  def change
    add_column :duty_types, :holiday_entitlement, :boolean, default: false
  end
end
