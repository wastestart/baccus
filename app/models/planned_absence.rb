class PlannedAbsence < ApplicationRecord
  has_paper_trail
  belongs_to :employee
  belongs_to :duty_type
  has_many :plan_occurrence_exceptions, dependent: :destroy
  has_many :schedule_exceptions, dependent: :destroy
  delegate :location, to: :employee, allow_nil: true, prefix: false

  validates :start_date, presence: true
  validates :end_date, presence: true
  validate :end_after_start

  after_commit :create_plan_occurrence_exceptions, on: [:create, :update]
  after_commit :create_schedule_exceptions, on: [:create, :update]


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
