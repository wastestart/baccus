class CreateEmployeeAdjustmentsSummaries < ActiveRecord::Migration[7.0]
  def change
    create_view :employee_adjustments_summaries
  end
end
