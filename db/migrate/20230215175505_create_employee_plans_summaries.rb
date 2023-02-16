class CreateEmployeePlansSummaries < ActiveRecord::Migration[7.0]
  def change
    create_view :employee_plans_summaries
  end
end
