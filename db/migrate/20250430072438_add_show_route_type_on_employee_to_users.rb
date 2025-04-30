class AddShowRouteTypeOnEmployeeToUsers < ActiveRecord::Migration[7.0]
  def change
    add_column :users, :show_route_type_on_employee, :boolean, default: false
  end
end
