class AddRouteTypeToVehicle < ActiveRecord::Migration[7.0]
  def change
    add_reference :vehicles, :route_type, null: true, foreign_key: true
  end
end
