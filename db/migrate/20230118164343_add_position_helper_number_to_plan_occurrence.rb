class AddPositionHelperNumberToPlanOccurrence < ActiveRecord::Migration[7.0]
  def change
    add_column :plan_occurrences, :position, :integer
    add_column :plan_occurrences, :helper_number, :integer, default: 0
  end
end
