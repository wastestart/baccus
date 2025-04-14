class AddRestrictedRouteTypesToVehicle < ActiveRecord::Migration[7.0]
  def change
    add_column :vehicles, :restricted_route_types, :integer, array: true, default: []
  end
end
