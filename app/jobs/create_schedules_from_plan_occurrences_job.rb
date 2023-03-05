class CreateSchedulesFromPlanOccurrencesJob < ApplicationJob
  queue_as :default

  def perform(date, location_id = nil)
    query = PlanOccurrence.where(date: date, active: true)
    query = query.where(location_id: location_id) if location_id.present?
    query.each do |plan_occurrence|
      next if plan_occurrence.schedule.present?

      @schedule = Schedule.create(
        name: plan_occurrence.display_name,
        plan_occurrence: plan_occurrence,
        location: plan_occurrence.location,
        vehicle: plan_occurrence.vehicle,
        driver: plan_occurrence.driver,
        helper_a: plan_occurrence.helper_a,
        helper_b: plan_occurrence.helper_b,
        helper_c: plan_occurrence.helper_c,
        trainee: plan_occurrence.trainee,
        date: plan_occurrence.date,
        position: plan_occurrence.position,
        helper_number: plan_occurrence.helper_number,
        waste_type_id: plan_occurrence.plan.waste_type_id,
        route_type_id: plan_occurrence.plan.route_type_id
      )
    end
  end
end
