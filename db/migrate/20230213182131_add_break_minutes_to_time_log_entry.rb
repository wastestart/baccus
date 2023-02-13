class AddBreakMinutesToTimeLogEntry < ActiveRecord::Migration[7.0]
  def change
    add_column :time_log_entries, :break_minutes, :integer
  end
end
