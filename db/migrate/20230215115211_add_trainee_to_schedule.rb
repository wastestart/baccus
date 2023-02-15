class AddTraineeToSchedule < ActiveRecord::Migration[7.0]
  def change
    add_reference :schedules, :trainee, null: true, foreign_key: { to_table: :employees}
  end
end
