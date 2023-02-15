class AddTraineeRolesToOrganisation < ActiveRecord::Migration[7.0]
  def change
    add_reference :organisations, :trainee_employee_role, null: true, foreign_key: { to_table: :employee_roles }
    add_reference :organisations, :trainee_duty_type, null: true, foreign_key: { to_table: :duty_types }
  end
end
