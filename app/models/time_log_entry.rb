class TimeLogEntry < ApplicationRecord
  belongs_to :time_log
  counter_culture :time_log
  counter_culture :time_log, column_name: proc {|model| model.complete? ? 'completed_time_log_entries_count' : nil }, column_names: { ["time_log_entries.complete = true"] => 'completed_time_log_entries_count'}
  belongs_to :schedule, optional: true
  belongs_to :employee
  belongs_to :employee_role, optional: true
  belongs_to :duty_type, optional: true
  
  before_save :set_complete

  def set_complete
    self.complete = completed?
  end

  private

  def completed?
   duty_type.present? && (!duty_type.working? || hours_worked.present?)
  end
end
