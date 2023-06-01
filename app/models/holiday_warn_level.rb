class HolidayWarnLevel < ApplicationRecord
  belongs_to :location
  belongs_to :employee_role
end
