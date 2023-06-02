class PlannedAbsence < ApplicationRecord
  include Absence
  has_paper_trail
  belongs_to :employee
  belongs_to :duty_type
  has_many :adjustments, -> { order(date: :asc) }, dependent: :destroy
  accepts_nested_attributes_for :adjustments, allow_destroy: true
  has_many :plan_occurrence_exceptions, dependent: :destroy
  has_many :schedule_exceptions, dependent: :destroy
  delegate :location, to: :employee, allow_nil: true, prefix: false

  validates :start_date, presence: true
  validates :end_date, presence: true
  validate :end_after_start

  # return array for this absence of all entitlement periods it covers and number of holiday days in each
  def holiday_days_per_entitlement_period
    entitlement_periods = []
    EntitlementPeriod.where("? BETWEEN start_date AND end_date", self.start_date).or(EntitlementPeriod.where("? BETWEEN start_date AND end_date", self.end_date)).each do |entitlement_period|
      period_start_date = [self.start_date, entitlement_period.start_date].max.to_date
      period_end_date = [self.end_date, entitlement_period.end_date].min.to_date

      days = if self.active? && self.duty_type.holiday_entitlement?
              ((period_start_date..period_end_date).count { |d| (1..self.employee.workdays_in_week).include?(d.wday) }) - half_days_in_absence_period(period_start_date, period_end_date)
             else
              0
             end

      entitlement_periods << {entitlement_period_id: entitlement_period.id, days: days}
    end

    entitlement_periods
  end

  def used_days_between(between_period_start_date, between_period_end_date)
    period_start_date = [self.start_date, between_period_start_date].max.to_date
    period_end_date = [self.end_date, between_period_end_date].min.to_date

    if self.active? && self.duty_type.holiday_entitlement?
      ((period_start_date..period_end_date).count { |d| (1..self.employee.workdays_in_week).include?(d.wday) }) - half_days_in_absence_period(period_start_date, period_end_date)
    else
      0
    end
  end

  private

  def half_days_in_absence_period(period_start_date, period_end_date)
    return 0 unless self.start_half_day? || self.end_half_day? # if neither half day is true then no deduction
    return 0.5 if period_start_date == period_end_date && (self.start_half_day? || self.end_half_day?) # single day absence and if either half day is true then it is a half day absence

    deduction_days = 0 
    deduction_days += 0.5 if self.start_half_day? && period_start_date == self.start_date && period_start_date.wday <= self.employee.workdays_in_week # if start half day is true and period start date is the same as the absence start date then it is a half day absence
    deduction_days += 0.5 if self.end_half_day? && period_end_date == self.end_date && period_end_date.wday <= self.employee.workdays_in_week  # if end half day is true and period end date is the same as the absence end date then it is a half day absence
    deduction_days
  end

  def end_after_start
    return if end_date.blank? || start_date.blank?

    errors.add(:end_date, "must be after the start date") if end_date < start_date
  end

  def check_and_create_plan_occurrence_exception(plan_occurrence)
    # Check if the plan occurrence is already covered by an exception
    return if PlanOccurrenceException.where(plan_occurrence: plan_occurrence, planned_absence: self).exists?

    # Create the exception
    PlanOccurrenceException.create!(plan_occurrence: plan_occurrence, planned_absence: self)
  end

  def check_and_create_schedule_exception(schedule)
    # Check if the schedule is already covered by an exception
    return if ScheduleException.where(schedule: schedule, planned_absence: self).exists?

    # Create the exception
    ScheduleException.create!(schedule: schedule, planned_absence: self)
  end
end
