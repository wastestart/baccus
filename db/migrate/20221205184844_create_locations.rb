class CreateLocations < ActiveRecord::Migration[7.0]
  def change
    create_table :locations do |t|
      t.string :name
      t.string :address
      t.string :post_code
      t.string :tel_no
      t.boolean :active, default: true

      t.timestamps
    end
  end
end
