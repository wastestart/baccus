class CreateFrequencyTypes < ActiveRecord::Migration[7.0]
  def change
    create_table :frequency_types do |t|
      t.string :description
      t.integer :weeks
      t.boolean :active, default: true

      t.timestamps
    end
  end
end
