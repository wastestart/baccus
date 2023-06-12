class AddEmployeeOnlyToUsers < ActiveRecord::Migration[7.0]
  def change
    add_column :users, :employee_only, :boolean, default: false
  end
end
