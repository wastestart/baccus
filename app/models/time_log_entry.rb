class TimeLogEntry < ApplicationRecord
  has_paper_trail
  belongs_to :time_log
  counter_culture :time_log
  counter_culture :time_log, column_name: proc { |model| model.complete? ? "completed_time_log_entries_count" : nil }, column_names: {["time_log_entries.complete = true"] => "completed_time_log_entries_count"}
  belongs_to :schedule, optional: true
  belongs_to :employee
  belongs_to :employee_role, optional: true
  belongs_to :duty_type, optional: true

  before_save :set_hours_worked
  before_save :set_duty_type_if_absence
  before_save :set_complete

  def set_complete
    self.complete = completed?
  end

  def set_hours_worked
    if end_time.present? && start_time.present?
      # first we elimnate the date part of the time
      start_time_only = start_time.strftime("%H:%M").to_time
      end_time_only = end_time.strftime("%H:%M").to_time

      # now if end time before start time we assume it is the next day
      if end_time_only < start_time_only
        end_time_only += 1.day
      end
      hours_worked = (end_time_only.to_time - start_time_only.to_time) / 3600.0
      hours_worked -= (break_minutes / 60.0) if break_minutes.present?
      self.hours_worked = hours_worked
    end

    if self.hours_worked.present?
      self.hours_worked = nil unless end_time.present? && start_time.present?
    end
  end

  def set_duty_type_if_absence
    return if completed?
    return if start_time.present? || end_time.present?

    planned_absence = PlannedAbsence.where(employee_id: employee_id, active: true).where("start_date <= ? AND end_date >= ?", time_log.date, time_log.date).first
    return unless planned_absence.present?

    self.duty_type_id = planned_absence.duty_type_id
  end

  private

  def completed?
    duty_type.present? && (!duty_type.working? || (start_time.present? && end_time.present?))
  end
end
