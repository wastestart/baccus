class AddRouteWasteToSchedules < ActiveRecord::Migration[7.0]
  def change
    add_reference :schedules, :waste_type, null: true, foreign_key: true
    add_reference :schedules, :route_type, null: true, foreign_key: true

    Schedule.all.each do |schedule|
      next if schedule.plan_occurrence.nil? || schedule.plan_occurrence.plan.nil?
      schedule.waste_type_id = schedule.plan_occurrence.plan.waste_type_id
      schedule.route_type_id = schedule.plan_occurrence.plan.route_type_id
      schedule.save
    end
  end
end
