class UpdatePlannedAbsencesLogsToVersion3 < ActiveRecord::Migration[7.0]
  def change
  
    update_view :planned_absences_logs, version: 3, revert_to_version: 2
  end
end
