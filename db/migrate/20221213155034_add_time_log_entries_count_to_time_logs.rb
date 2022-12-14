class AddTimeLogEntriesCountToTimeLogs < ActiveRecord::Migration[7.0]
  def self.up
    add_column :time_logs, :time_log_entries_count, :integer, null: false, default: 0
    add_column :time_logs, :completed_time_log_entries_count, :integer, null: false, default: 0
    TimeLogEntry.counter_culture_fix_counts
  end

  def self.down
    remove_column :time_logs, :time_log_entries_count
    remove_column :time_logs, :completed_time_log_entries_count
  end
end
