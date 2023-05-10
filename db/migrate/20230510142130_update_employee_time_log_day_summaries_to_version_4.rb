class UpdateEmployeeTimeLogDaySummariesToVersion4 < ActiveRecord::Migration[7.0]
  def change
  
    update_view :employee_time_log_day_summaries, version: 4, revert_to_version: 3
  end
end
