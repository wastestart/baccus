class AddStartTippingDescriptionsToPlan < ActiveRecord::Migration[7.0]
  def change
    add_column :plans, :start_description, :string
    add_column :plans, :tipping_description, :string
  end
end
