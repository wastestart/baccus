class PlannedAbsence < ApplicationRecord
  belongs_to :employee
  belongs_to :duty_type

  validates :start, presence: true
  validates :end, presence: true
  validate :end_after_start


  private

  def end_after_start
    return if self.end.blank? || start.blank?

    errors.add(:end, "must be after the start date") if self.end < start
  end


end
