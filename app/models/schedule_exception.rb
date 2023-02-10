class ScheduleException < ApplicationRecord
  belongs_to :schedule
  counter_culture :schedule
  belongs_to :planned_absence
end
