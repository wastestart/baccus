class PlannedAbsence < ApplicationRecord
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

  after_commit :create_plan_occurrence_exceptions, on: [:create, :update]
  after_commit :create_schedule_exceptions, on: [:create, :update]
  after_commit :update_time_log_entries, on: [:create, :update]
  after_commit :schedule_update_employee_entitlement_used_days, on: [:create, :update]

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

  def update_time_log_entries 
    # Get all time log entries in the date range
    time_log_entries = TimeLogEntry.eager_load(:time_log).where(time_log: {date: start_date..end_date}).where(employee_id: employee_id, complete: false)
    time_log_entries.each do |time_log_entry|
      next if time_log_entry.start_time.present? || time_log_entry.end_time.present?

      time_log_entry.update(duty_type_id: self.duty_type_id)
    end
  end

  def create_plan_occurrence_exceptions
    # Plan occurrence exceptions are transient and so we can delete them all and recreate them
    PlanOccurrenceException.where(planned_absence: self).destroy_all

    # do nothing if the absence is not active
    return unless self.active? 

    # Get all plan occurrences in the date range
    plan_occurrences = PlanOccurrence.where(date: start_date..end_date, active: true)
    plan_occurrences.each do |plan_occurrence|    
      check_and_create_plan_occurrence_exception(plan_occurrence) if self.employee_id == plan_occurrence.driver_id
      check_and_create_plan_occurrence_exception(plan_occurrence) if self.employee_id == plan_occurrence.helper_a_id
      check_and_create_plan_occurrence_exception(plan_occurrence) if self.employee_id == plan_occurrence.helper_b_id
      check_and_create_plan_occurrence_exception(plan_occurrence) if self.employee_id == plan_occurrence.helper_c_id
    end
  end

  def create_schedule_exceptions
    # Schedule exceptions are transient and so we can delete them all and recreate them
    ScheduleException.where(planned_absence: self).destroy_all

    # do nothing if the absence is not active
    return unless self.active?

    # Get all schedules in the date range
    schedules = Schedule.where(date: start_date..end_date, active: true)
    schedules.each do |schedule|
      check_and_create_schedule_exception(schedule) if self.employee_id == schedule.driver_id
      check_and_create_schedule_exception(schedule) if self.employee_id == schedule.helper_a_id
      check_and_create_schedule_exception(schedule) if self.employee_id == schedule.helper_b_id
      check_and_create_schedule_exception(schedule) if self.employee_id == schedule.helper_c_id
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

  def schedule_update_employee_entitlement_used_days
    CalculateEmployeeEntitlementUsedDaysJob.perform_later(self.employee_id)
  end
end
