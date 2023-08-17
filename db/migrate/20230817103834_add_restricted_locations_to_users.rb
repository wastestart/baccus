class AddRestrictedLocationsToUsers < ActiveRecord::Migration[7.0]
  def change
    add_column :users, :restricted_locations, :integer, array: true, default: []
  end
end
