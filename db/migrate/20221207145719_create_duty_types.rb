class CreateDutyTypes < ActiveRecord::Migration[7.0]
  def change
    create_table :duty_types do |t|
      t.string :description
      t.boolean :working, default: false
      t.boolean :authorised, default: false
      t.boolean :active, default: true

      t.timestamps
    end
  end
end
