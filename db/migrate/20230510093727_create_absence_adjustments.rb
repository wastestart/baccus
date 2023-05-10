class CreateAbsenceAdjustments < ActiveRecord::Migration[7.0]
  def change
    create_view :absence_adjustments
  end
end
