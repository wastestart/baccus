class PlannedAbsence < ApplicationRecord
  belongs_to :employee
  belongs_to :duty_type
end
