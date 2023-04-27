class CreateOverlappingTimeLogEntries < ActiveRecord::Migration[7.0]
  def change
    create_view :overlapping_time_log_entries
  end
end
