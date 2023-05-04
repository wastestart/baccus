class AddExcludeExceptionReportToDutyType < ActiveRecord::Migration[7.0]
  def change
    add_column :duty_types, :exclude_time_log_exception_report, :boolean, default: false
  end
end
