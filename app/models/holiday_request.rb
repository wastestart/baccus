class HolidayRequest < ApplicationRecord
  include EndAfterStartValidator
  
  belongs_to :employee
  belongs_to :duty_type
  belongs_to :holiday_request_status
  belongs_to :planned_absence, optional: true

  scope :pending , -> { where(holiday_request_status_id: HolidayRequestStatus::PENDING) }
  scope :approved , -> { where(holiday_request_status_id: HolidayRequestStatus::APPROVED) }
  scope :declined , -> { where(holiday_request_status_id: HolidayRequestStatus::DECLINED) }

  validates :start_date, presence: true
  validates :end_date, presence: true
end
