class CreateScheduleTimeLogsSummaries < ActiveRecord::Migration[7.0]
  def change
    create_view :schedule_time_logs_summaries
  end
end
