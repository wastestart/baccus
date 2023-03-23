class CreateEmployeeTimeLogDaySummaries < ActiveRecord::Migration[7.0]
  def change
    create_view :employee_time_log_day_summaries
  end
end
