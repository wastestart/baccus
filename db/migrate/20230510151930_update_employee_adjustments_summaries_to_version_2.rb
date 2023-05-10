class UpdateEmployeeAdjustmentsSummariesToVersion2 < ActiveRecord::Migration[7.0]
  def change
  
    update_view :employee_adjustments_summaries, version: 2, revert_to_version: 1
  end
end
