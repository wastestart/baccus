class AddAutoDetermineSpareVehcilesToLocation < ActiveRecord::Migration[7.0]
  def change
    add_column :locations, :auto_determine_spare_vehicles, :boolean, default: false
  end
end
