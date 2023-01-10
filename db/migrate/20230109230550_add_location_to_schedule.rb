class AddLocationToSchedule < ActiveRecord::Migration[7.0]
  def self.up
    add_reference :schedules, :location, null: true, foreign_key: true
    Schedule.all.each do |schedule|
      schedule.update(location_id: schedule.plan_occurrence.location_id)
    end
  end

  def self.down
    remove_column :schedules, :location_id
  end
end
