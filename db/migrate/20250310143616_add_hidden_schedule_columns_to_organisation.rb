class AddHiddenScheduleColumnsToOrganisation < ActiveRecord::Migration[7.0]
  def change
    add_column :organisations, :hidden_schedule_columns, :string, array: true, default: []
  end
end
