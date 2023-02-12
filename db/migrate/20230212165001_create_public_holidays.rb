class CreatePublicHolidays < ActiveRecord::Migration[7.0]
  def change
    create_table :public_holidays do |t|
      t.string :description
      t.date :date
      t.boolean :active, default: true

      t.timestamps
    end
  end
end
