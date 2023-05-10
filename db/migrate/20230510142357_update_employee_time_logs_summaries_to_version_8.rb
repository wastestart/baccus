class UpdateEmployeeTimeLogsSummariesToVersion8 < ActiveRecord::Migration[7.0]
  def change
  
    update_view :employee_time_logs_summaries, version: 8, revert_to_version: 7
  end
end
