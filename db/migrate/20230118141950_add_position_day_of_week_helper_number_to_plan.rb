class AddPositionDayOfWeekHelperNumberToPlan < ActiveRecord::Migration[7.0]
  def change
    add_column :plans, :position, :integer
    add_column :plans, :day_of_week, :integer
    add_column :plans, :helper_number, :integer, default: 0

    Plan.all.each do |plan|
      plan.day_of_week = plan.start_date.cwday
      plan.save
    end
  end
end
