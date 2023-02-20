class CreateScheduleMaintenances < ActiveRecord::Migration[7.0]
  def change
    create_table :schedule_maintenances do |t|
      t.date :date
      t.references :location, null: false, foreign_key: true
      t.integer :off_road_vehicles, array: true, default: []
      t.integer :spare_commercial_vehicles, array: true, default: []
      t.integer :spare_domestic_vehicles, array: true, default: []
      t.integer :spare_drivers, array: true, default: []
      t.integer :spare_helpers, array: true, default: []

      t.timestamps
      
      t.index [:date, :location_id], unique: true
    end
  end
end
