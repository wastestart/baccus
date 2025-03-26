class CreateOfficeRosters < ActiveRecord::Migration[7.0]
  def change
    create_table :office_rosters do |t|
      t.string :name
      t.string :name_color, default: "#ffffff"
      t.string :monday_text
      t.string :monday_color, default: "#ffffff"
      t.string :tuesday_text
      t.string :tuesday_color, default: "#ffffff"
      t.string :wednesday_text
      t.string :wednesday_color, default: "#ffffff"
      t.string :thursday_text
      t.string :thursday_color, default: "#ffffff"
      t.string :friday_text
      t.string :friday_color, default: "#ffffff"
      t.string :saturday_text
      t.string :saturday_color, default: "#ffffff"
      t.string :sunday_text
      t.string :sunday_color, default: "#ffffff"

      t.timestamps
    end
  end
end
