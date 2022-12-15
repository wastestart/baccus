class AddModifiedToPlanOccurrence < ActiveRecord::Migration[7.0]
  def change
    add_column :plan_occurrences, :modified, :boolean, default: false
  end
end
