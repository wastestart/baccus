class CreatePayrollPlannedAbsences < ActiveRecord::Migration[7.0]
  def change
    create_view :payroll_planned_absences
  end
end
