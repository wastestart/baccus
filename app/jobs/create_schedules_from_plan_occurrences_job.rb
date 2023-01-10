class CreateSchedulesFromPlanOccurrencesJob < ApplicationJob
  queue_as :default

  def perform(date)
    PlanOccurrence.where(date: date, active: true).each do |plan_occurrence|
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
        date: plan_occurrence.date
      )
    end
  end
end
