class UpdateEmployeeTimeLogsSummariesToVersion5 < ActiveRecord::Migration[7.0]
  def change
  
    update_view :employee_time_logs_summaries, version: 5, revert_to_version: 4
  end
end
