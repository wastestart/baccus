class AddLocationToTimeLog < ActiveRecord::Migration[7.0]
  def self.up
    add_reference :time_logs, :location, null: true, foreign_key: true
    TimeLog.all.each do |time_log|
      schedule = time_log.time_log_entries.first&.schedule
      time_log.update(location_id: schedule.location_id) if schedule
    end
  end

  def self.down
    remove_column :time_logs, :location_id
  end
end
