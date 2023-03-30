class CreatePlannedAbsencesLogs < ActiveRecord::Migration[7.0]
  def change
    create_view :planned_absences_logs
  end
end
