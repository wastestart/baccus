class CreateSchedulesFromPlanOccurrencesJob < ApplicationJob
  queue_as :default

  def perform(date, location_id = nil, route_type_id = nil)
    query = PlanOccurrence.includes(:plan).where(date: date, active: true)
    query = query.where(location_id: location_id) if location_id.present?
    query = query.where(plan: {route_type_id: route_type_id}) if route_type_id.present?
    query.each do |plan_occurrence|
      next if plan_occurrence.schedule.present?

      @schedule = Schedule.find_or_create_by(plan_occurrence: plan_occurrence) do |schedule|
        schedule.name = plan_occurrence.display_name
        schedule.location = plan_occurrence.location
        schedule.vehicle = plan_occurrence.vehicle
        schedule.driver = plan_occurrence.driver
        schedule.helper_a = plan_occurrence.helper_a
        schedule.helper_b = plan_occurrence.helper_b
        schedule.helper_c = plan_occurrence.helper_c
        schedule.trainee = plan_occurrence.trainee
        schedule.date = plan_occurrence.date
        schedule.position = plan_occurrence.position
        schedule.helper_number = plan_occurrence.helper_number
        schedule.waste_type_id = plan_occurrence.plan.waste_type_id
        schedule.route_type_id = plan_occurrence.plan.route_type_id
        schedule.start_description = plan_occurrence.plan_start_description
        schedule.tipping_description = plan_occurrence.plan_tipping_description
        schedule.no_employee_type_restriction = plan_occurrence.plan.no_employee_type_restriction
      end
    end
  end
end
