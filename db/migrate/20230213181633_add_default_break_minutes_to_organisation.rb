class AddDefaultBreakMinutesToOrganisation < ActiveRecord::Migration[7.0]
  def change
    add_column :organisations, :default_break_minutes, :integer
  end
end
