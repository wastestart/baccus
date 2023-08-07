class AddScheduleHighlightsToSchedule < ActiveRecord::Migration[7.0]
  def change
    add_column :schedules, :highlights, :jsonb, array: true, default: []
  end
end
