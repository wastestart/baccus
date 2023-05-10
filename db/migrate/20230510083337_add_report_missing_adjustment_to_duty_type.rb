class AddReportMissingAdjustmentToDutyType < ActiveRecord::Migration[7.0]
  def change
    add_column :duty_types, :report_missing_adjustment, :boolean, default: false
  end
end
