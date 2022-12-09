class CreatePlans < ActiveRecord::Migration[7.0]
  def change
    create_table :plans do |t|
      t.string :name
      t.references :route_type, null: false, foreign_key: true
      t.references :waste_type, null: false, foreign_key: true
      t.references :location, null: false, foreign_key: true
      t.references :vehicle, null: true, foreign_key: true
      t.references :driver, null: true, foreign_key: { to_table: :employees }    
      t.references :helper_a, null: true, foreign_key: { to_table: :employees }    
      t.references :helper_b, null: true, foreign_key: { to_table: :employees }    
      t.references :helper_c, null: true, foreign_key: { to_table: :employees }    
      t.boolean :active, default: true
      t.references :frequency_type, null: false, foreign_key: true
      t.date :start
      t.date :end

      t.timestamps
    end
  end
end
