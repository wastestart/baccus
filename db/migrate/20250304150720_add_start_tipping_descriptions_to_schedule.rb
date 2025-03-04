class AddStartTippingDescriptionsToSchedule < ActiveRecord::Migration[7.0]
  def change
    add_column :schedules, :start_description, :string
    add_column :schedules, :tipping_description, :string
  end
end
