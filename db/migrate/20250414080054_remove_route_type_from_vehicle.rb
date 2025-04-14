class RemoveRouteTypeFromVehicle < ActiveRecord::Migration[7.0]
  def change
    remove_reference :vehicles, :route_type, foreign_key: true
  end
end
