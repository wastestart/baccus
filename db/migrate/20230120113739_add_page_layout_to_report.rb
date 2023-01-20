class AddPageLayoutToReport < ActiveRecord::Migration[7.0]
  def change
    add_column :reports, :page_layout, :string
  end
end
