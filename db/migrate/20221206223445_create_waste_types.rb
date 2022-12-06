class CreateWasteTypes < ActiveRecord::Migration[7.0]
  def change
    create_table :waste_types do |t|
      t.string :description
      t.boolean :active, default: true

      t.timestamps
    end
  end
end
