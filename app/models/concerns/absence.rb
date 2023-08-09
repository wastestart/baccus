module Absence
  extend ActiveSupport::Concern

  included do
    after_commit :create_schedule_exceptions, on: [:create, :update]
    after_commit :create_plan_occurrence_exceptions, on: [:create, :update]
    after_commit :update_time_log_entries, on: [:create, :update]
    after_commit :schedule_update_employee_entitlement_used_days, on: [:create, :update]
  end

  private

  def create_plan_occurrence_exceptions
    CreatePlanOccurrenceExceptionsJob.perform_later(id)
  end

  def create_schedule_exceptions
    # Schedule exceptions are transient and so we can delete them all and recreate them
    ScheduleException.where(planned_absence: self).destroy_all

    # do nothing if the absence is not active
    return unless active?

    # Get all schedules in the date range
    schedules = Schedule.where(date: start_date..end_date, active: true)
    schedules.each do |schedule|
      check_and_create_schedule_exception(schedule) if employee_id == schedule.driver_id
      check_and_create_schedule_exception(schedule) if employee_id == schedule.helper_a_id
      check_and_create_schedule_exception(schedule) if employee_id == schedule.helper_b_id
      check_and_create_schedule_exception(schedule) if employee_id == schedule.helper_c_id
    end
  end

  def update_time_log_entries
    UpdateTimeLogEntriesFromAbsenceJob.perform_later(id)
  end

  def schedule_update_employee_entitlement_used_days
    CalculateEmployeeEntitlementUsedDaysJob.perform_later(employee_id)
  end
end
