class Report < ApplicationRecord
  has_paper_trail
  REPORT_MONTHLY_PAYROLL = 1
  REPORT_WEEKLY_SCHEDULE = 2
  REPORT_DAILY_SCHEDULE = 3

  acts_as_list
  has_many :report_sections, dependent: :destroy
  has_many :report_parameters, dependent: :destroy
end
