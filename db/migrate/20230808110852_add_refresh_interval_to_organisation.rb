class AddRefreshIntervalToOrganisation < ActiveRecord::Migration[7.0]
  def change
    add_column :organisations, :refresh_interval, :integer, default: 2000
  end
end
