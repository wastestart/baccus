class ChangeDaysTypeOnExtraHolidayReasons < ActiveRecord::Migration[7.0]
  def up
    change_column :extra_holiday_entitlement_reasons, :default_days, :decimal, precision: 5, scale: 2
  end

  def down
    change_column :extra_holiday_entitlement_reasons, :default_days, :integer
  end
end
