class HolidayRequest < ApplicationRecord
  include EndAfterStartValidator
  
  belongs_to :employee
  belongs_to :duty_type
  belongs_to :holiday_request_status
  belongs_to :planned_absence, optional: true
  belongs_to :handled_by, class_name: 'User', optional: true

  scope :pending , -> { where(holiday_request_status_id: HolidayRequestStatus::PENDING) }
  scope :approved , -> { where(holiday_request_status_id: HolidayRequestStatus::APPROVED) }
  scope :declined , -> { where(holiday_request_status_id: HolidayRequestStatus::DECLINED) }

  validates :start_date, presence: true
  validates :end_date, presence: true

  def approve(handled_by = nil)
    handled_by_id = handled_by.present? ? handled_by.id : Current.user.id
    ActiveRecord::Base.transaction do
      planned_absence = PlannedAbsence.create!(employee_id: employee_id, start_date: start_date, end_date: end_date, duty_type_id: duty_type_id, start_half_day: start_half_day, end_half_day: end_half_day, notes: supervisor_notes)
      update!(holiday_request_status_id: HolidayRequestStatus::APPROVED, planned_absence_id: planned_absence.id, handled_by_id: handled_by_id)
    end

    result = planned_absence.present? && planned_absence.persisted?
  end

  def decline(declined_notes, handled_by = nil)
    handled_by_id = handled_by.present? ? handled_by.id : Current.user.id
    update!(holiday_request_status_id: HolidayRequestStatus::DECLINED, declined_notes: declined_notes, handled_by_id: handled_by_id)
  end
end
