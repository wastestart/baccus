class AddTimeSheetRequiredToEmployee < ActiveRecord::Migration[7.0]
  def change
    add_column :employees, :timesheet_required, :boolean, default: false
  end
end
