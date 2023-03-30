class UpdateEmployeeTimeLogsSummariesToVersion7 < ActiveRecord::Migration[7.0]
  def change
  
    update_view :employee_time_logs_summaries, version: 7, revert_to_version: 6
  end
end
