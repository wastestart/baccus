class CreateReports < ActiveRecord::Migration[7.0]
  def change
    create_table :reports do |t|
      t.string :title
      t.string :description
      t.boolean :active, default: true
      t.integer :position

      t.timestamps
    end
  end
end
