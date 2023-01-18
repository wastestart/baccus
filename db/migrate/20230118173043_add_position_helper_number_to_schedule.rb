class AddPositionHelperNumberToSchedule < ActiveRecord::Migration[7.0]
  def change
    add_column :schedules, :position, :integer
    add_column :schedules, :helper_number, :integer, default: 0
  end
end
