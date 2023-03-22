class AddIncludeSaturdayAsWorkdayToEmployee < ActiveRecord::Migration[7.0]
  def change
    add_column :employees, :include_saturday_as_workday, :boolean, default: false
  end
end
