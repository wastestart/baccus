class AddBuildInAdvanceWeeksToOrganisation < ActiveRecord::Migration[7.0]
  def change
    add_column :organisations, :build_in_advance_weeks, :integer
  end
end
