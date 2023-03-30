class UpdateEmployeeTimeLogDaySummariesToVersion3 < ActiveRecord::Migration[7.0]
  def change
  
    update_view :employee_time_log_day_summaries, version: 3, revert_to_version: 2
  end
end
