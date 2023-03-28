class AddReadOnlyToUsers < ActiveRecord::Migration[7.0]
  def change
    add_column :users, :read_only, :boolean, default: false
  end
end
