module Absence
  extend ActiveSupport::Concern

  included do
    after_commit :create_plan_occurrence_exceptions, on: [:create, :update]
    after_commit :create_schedule_exceptions, on: [:create, :update]
    after_commit :update_time_log_entries, on: [:create, :update]
    after_commit :schedule_update_employee_entitlement_used_days, on: [:create, :update]
  end

  private
    def create_plan_occurrence_exceptions
      # Plan occurrence exceptions are transient and so we can delete them all and recreate them
      PlanOccurrenceException.where(planned_absence: self).destroy_all

      # do nothing if the absence is not active
      return unless self.active? 

      # Get all plan occurrences in the date range
      plan_occurrences = PlanOccurrence.where(date: start_date..end_date, active: true)
      plan_occurrences.each do |plan_occurrence|    
        check_and_create_plan_occurrence_exception(plan_occurrence) if self.employee_id == plan_occurrence.driver_id
        check_and_create_plan_occurrence_exception(plan_occurrence) if self.employee_id == plan_occurrence.helper_a_id
        check_and_create_plan_occurrence_exception(plan_occurrence) if self.employee_id == plan_occurrence.helper_b_id
        check_and_create_plan_occurrence_exception(plan_occurrence) if self.employee_id == plan_occurrence.helper_c_id
      end
    end

    def create_schedule_exceptions
      # Schedule exceptions are transient and so we can delete them all and recreate them
      ScheduleException.where(planned_absence: self).destroy_all

      # do nothing if the absence is not active
      return unless self.active?

      # Get all schedules in the date range
      schedules = Schedule.where(date: start_date..end_date, active: true)
      schedules.each do |schedule|
        check_and_create_schedule_exception(schedule) if self.employee_id == schedule.driver_id
        check_and_create_schedule_exception(schedule) if self.employee_id == schedule.helper_a_id
        check_and_create_schedule_exception(schedule) if self.employee_id == schedule.helper_b_id
        check_and_create_schedule_exception(schedule) if self.employee_id == schedule.helper_c_id
      end
    end

    def update_time_log_entries 
      # Get all time log entries in the date range
      time_log_entries = TimeLogEntry.eager_load(:time_log).where(time_log: {date: start_date..end_date}).where(employee_id: employee_id, complete: false)
      time_log_entries.each do |time_log_entry|
        next if time_log_entry.start_time.present? || time_log_entry.end_time.present?

        time_log_entry.update(duty_type_id: self.duty_type_id)
      end
    end

    def schedule_update_employee_entitlement_used_days
      CalculateEmployeeEntitlementUsedDaysJob.perform_later(self.employee_id)
    end
end