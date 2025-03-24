class AddNoEmployeeTypeRestrictToSchedule < ActiveRecord::Migration[7.0]
  def change
    add_column :schedules, :no_employee_type_restriction, :boolean, default: false
  end
end
