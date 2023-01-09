class Employee < ApplicationRecord
  has_paper_trail
  belongs_to :location, optional: true
  belongs_to :employee_role, optional: true
  has_many :planned_absences, dependent: :destroy
  has_many :adjustments, dependent: :destroy
  has_many :time_log_entries, dependent: :destroy

  has_person_name
  validates :name, presence: true

  def hours_summary(year, month)
    EmployeeTimeLogsSummary.where(id: id, time_year: year, time_month: month).first
  end

  def adjustment_summary(year, month)
    EmployeeAdjustmentsSummary.where(id: id, adjustment_year: year, adjustment_month: month).first
  end
end
