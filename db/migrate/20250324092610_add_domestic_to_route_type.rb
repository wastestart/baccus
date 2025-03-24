class AddDomesticToRouteType < ActiveRecord::Migration[7.0]
  def change
    add_column :route_types, :domestic, :boolean, default: false
  end
end
