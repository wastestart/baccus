class UpdateEmployeeTimeLogsSummariesToVersion6 < ActiveRecord::Migration[7.0]
  def change
  
    update_view :employee_time_logs_summaries, version: 6, revert_to_version: 5
  end
end
