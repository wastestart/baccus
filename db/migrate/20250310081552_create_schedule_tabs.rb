class CreateScheduleTabs < ActiveRecord::Migration[7.0]
  def change
    create_table :schedule_tabs do |t|
      t.string :name
      t.integer :location_ids, array: true, default: []
      t.integer :route_type_ids, array: true, default: []
      t.string :hidden_columns, array: true, default: []

      t.timestamps
    end
  end
end
