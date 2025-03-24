class AddRestrictedRouteTypesToEmployee < ActiveRecord::Migration[7.0]
  def change
    add_column :employees, :restricted_route_types, :integer, array: true, default: []
  end
end
