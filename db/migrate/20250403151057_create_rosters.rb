class CreateRosters < ActiveRecord::Migration[7.0]
  def change
    create_table :rosters do |t|
      t.string :description
      t.integer :position
      t.boolean :show, default: true
      t.boolean :active, default: true

      t.timestamps
    end
  end
end
