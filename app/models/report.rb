class Report < ApplicationRecord
  has_paper_trail
  REPORT_MONTHLY_PAYROLL = 1
  REPORT_WEEKLY_SCHEDULE = 2
  REPORT_DAILY_SCHEDULE = 3
  REPORT_DAILY_SCHEDULE_LARGE = 4
  REPORT_WEEKLY_SCHEDULE_LARGE = 5
  REPORT_UPCOMING_ABSENCES = 6

  acts_as_list
  has_many :report_sections, dependent: :destroy
  has_many :report_parameters, dependent: :destroy
end
