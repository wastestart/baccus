class CreateRouteTypes < ActiveRecord::Migration[7.0]
  def change
    create_table :route_types do |t|
      t.string :description
      t.boolean :active, default: true

      t.timestamps
    end
  end
end
