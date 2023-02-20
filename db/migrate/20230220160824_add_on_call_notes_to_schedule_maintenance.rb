class AddOnCallNotesToScheduleMaintenance < ActiveRecord::Migration[7.0]
  def change
    add_column :schedule_maintenances, :on_call_notes, :text
  end
end
