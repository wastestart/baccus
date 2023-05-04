class UpdateTimeLogAbsenceNoPlannedAbsencesToVersion2 < ActiveRecord::Migration[7.0]
  def change
  
    update_view :time_log_absence_no_planned_absences, version: 2, revert_to_version: 1
  end
end
