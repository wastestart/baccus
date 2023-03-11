class CreateScheduledEmployees < ActiveRecord::Migration[7.0]
  def change
    create_view :scheduled_employees
  end
end
