class CreateVehicles < ActiveRecord::Migration[7.0]
  def change
    create_table :vehicles do |t|
      t.string :registration_no
      t.string :notes
      t.references :location, null: false, foreign_key: true
      t.boolean :active, default: true
      t.boolean :hired

      t.timestamps
    end
  end
end
