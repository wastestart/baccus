class HolidayRequest < ApplicationRecord
  belongs_to :employee
  belongs_to :duty_type
  belongs_to :holiday_request_status
  belongs_to :planned_absence, optional: true

  scope :pending , -> { where(holiday_request_status_id: 1) }
  scope :approved , -> { where(holiday_request_status_id: 2) }
  scope :declined , -> { where(holiday_request_status_id: 3) }
end
