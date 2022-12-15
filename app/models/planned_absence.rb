class PlannedAbsence < ApplicationRecord
  belongs_to :employee
  belongs_to :duty_type
  has_many :plan_occurrence_exceptions, dependent: :destroy

  validates :start, presence: true
  validates :end, presence: true
  validate :end_after_start

  after_commit :create_plan_occurrence_exceptions, on: [:create, :update]


  def create_plan_occurrence_exceptions
    # Plan occurrence exceptions are transient and so we can delete them all and recreate them
    PlanOccurrenceException.where(planned_absence: self).destroy_all

    # do nothing if the absence is not active
    return unless self.active? 

    # Get all plan occurrences in the date range
    plan_occurrences = PlanOccurrence.where(date: start..self.end, active: true)
    plan_occurrences.each do |plan_occurrence|    
      check_and_create_plan_occurrence_exception(plan_occurrence) if self.employee_id == plan_occurrence.driver_id
      check_and_create_plan_occurrence_exception(plan_occurrence) if self.employee_id == plan_occurrence.helper_a_id
      check_and_create_plan_occurrence_exception(plan_occurrence) if self.employee_id == plan_occurrence.helper_b_id
      check_and_create_plan_occurrence_exception(plan_occurrence) if self.employee_id == plan_occurrence.helper_c_id
    end
  end

  private

  def end_after_start
    return if self.end.blank? || start.blank?

    errors.add(:end, "must be after the start date") if self.end < start
  end

  def check_and_create_plan_occurrence_exception(plan_occurrence)
    # Check if the plan occurrence is already covered by an exception
    return if PlanOccurrenceException.where(plan_occurrence: plan_occurrence, planned_absence: self).exists?

    # Create the exception
    PlanOccurrenceException.create!(plan_occurrence: plan_occurrence, planned_absence: self)
  end

end
