class AddDefaultHoursToEmployee < ActiveRecord::Migration[7.0]
  def change
    add_column :employees, :default_hours, :decimal, precision: 5, scale: 2
  end
end
