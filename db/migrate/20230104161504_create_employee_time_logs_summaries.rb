class CreateEmployeeTimeLogsSummaries < ActiveRecord::Migration[7.0]
  def change
    create_view :employee_time_logs_summaries
  end
end
