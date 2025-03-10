class UserScheduleTab < ApplicationRecord
  belongs_to :user
  belongs_to :schedule_tab

  acts_as_list scope: :user
end
