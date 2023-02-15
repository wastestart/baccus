class AddTraineeToPlanOccurrence < ActiveRecord::Migration[7.0]
  def change
    add_reference :plan_occurrences, :trainee, null: true, foreign_key: { to_table: :employees}
  end
end
