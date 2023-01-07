class AddScheduledWeighingsTotalScheduledWeighingsCountToSchedule < ActiveRecord::Migration[7.0]
  def change
    add_column :schedules, :schedule_weighings_total, :decimal, precision: 12, scale: 3, null: false, default: 0
    add_column :schedules, :schedule_weighings_count, :integer, null: false, default: 0
  end
end
