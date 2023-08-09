class CreatePlanOccurrenceExceptionsJob < ApplicationJob
  sidekiq_options retry: false
  queue_as :default

  def perform(planned_absence_id)
    planned_absence = PlannedAbsence.find(planned_absence_id)

    # Plan Occurrence exceptions are transient and so we can delete them all and recreate them
    PlanOccurrenceException.where(planned_absence: planned_absence).destroy_all

    # do nothing further if the absence is not active
    return unless planned_absence.active?

    # Get all plan occurrences in the date range
    start_date = planned_absence.start_date
    end_date = planned_absence.end_date
    plan_occurrences = PlanOccurrence.where(date: start_date..end_date, active: true)
    plan_occurrences.each do |plan_occurrence|
      planned_absence.check_and_create_plan_occurrence_exception(plan_occurrence) if planned_absence.employee_id == plan_occurrence.driver_id
      planned_absence.check_and_create_plan_occurrence_exception(plan_occurrence) if planned_absence.employee_id == plan_occurrence.helper_a_id
      planned_absence.check_and_create_plan_occurrence_exception(plan_occurrence) if planned_absence.employee_id == plan_occurrence.helper_b_id
      planned_absence.check_and_create_plan_occurrence_exception(plan_occurrence) if planned_absence.employee_id == plan_occurrence.helper_c_id
    end
  end
end
