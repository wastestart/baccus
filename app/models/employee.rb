class Employee < ApplicationRecord
  has_paper_trail
  belongs_to :location, optional: true
  belongs_to :employee_role, optional: true
  has_many :planned_absences, dependent: :destroy
  has_many :adjustments, dependent: :destroy
  has_many :time_log_entries, dependent: :destroy

  has_person_name
  validates :name, presence: true

  def workdays_in_week
    include_saturday_as_workday ? 6 : 5
  end

  def hours_summary(year, month)
    EmployeeTimeLogsSummary.where(id: id, time_year: year, time_month: month).first
  end

  def adjustment_summary(year, month)
    EmployeeAdjustmentsSummary.where(id: id, adjustment_year: year, adjustment_month: month).first
  end

  def working_days_in_month(year, month)
    (Date.new(year, month, 1)..Date.new(year, month, -1)).count { |d| (1..workdays_in_week).include?(d.wday) }
  end

  def time_records_completed_in_month?(year, month)
    TimeLogEntry.joins(:time_log).where(employee_id: id, complete: false).where("time_logs.date >= ? AND time_logs.date <= ?", Date.new(year, month, 1), Date.new(year, month, -1)).empty?
  end
end
