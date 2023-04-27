class CreateTimeLogAbsenceNoPlannedAbsences < ActiveRecord::Migration[7.0]
  def change
    create_view :time_log_absence_no_planned_absences
  end
end
