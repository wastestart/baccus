class UpdatePayrollPlannedAbsencesToVersion2 < ActiveRecord::Migration[7.0]
  def change
  
    update_view :payroll_planned_absences, version: 2, revert_to_version: 1
  end
end
