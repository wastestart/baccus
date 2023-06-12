class HolidayWarnLevel < ApplicationRecord
  has_paper_trail
  belongs_to :location
  belongs_to :employee_role
end
