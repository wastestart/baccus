class AddColorToRouteType < ActiveRecord::Migration[7.0]
  def change
    add_column :route_types, :color, :string
  end
end
