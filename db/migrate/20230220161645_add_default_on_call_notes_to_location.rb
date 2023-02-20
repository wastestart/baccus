class AddDefaultOnCallNotesToLocation < ActiveRecord::Migration[7.0]
  def change
    add_column :locations, :default_on_call_notes, :text
  end
end
