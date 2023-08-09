class UpdateTimeLogEntriesFromAbsenceJob < ApplicationJob
  sidekiq_options retry: false
  queue_as :default

  def perform(planned_absence_id)
    planned_absence = PlannedAbsence.find(planned_absence_id)

    return unless planned_absence.active?

    # Get all time log entries in the date range
    start_date = planned_absence.start_date
    end_date = planned_absence.end_date
    time_log_entries = TimeLogEntry.eager_load(:time_log).where(time_log: {date: start_date..end_date}).where(employee_id: planned_absence.employee_id, complete: false)
    time_log_entries.each do |time_log_entry|
      next if time_log_entry.start_time.present? || time_log_entry.end_time.present?

      time_log_entry.update(duty_type_id: planned_absence.duty_type_id)
    end
  end
end
