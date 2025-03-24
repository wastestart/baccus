class PlanOccurrence < ApplicationRecord
  has_paper_trail
  belongs_to :vehicle, optional: true
  belongs_to :location
  belongs_to :driver, class_name: "Employee", optional: true
  belongs_to :helper_a, class_name: "Employee", optional: true
  belongs_to :helper_b, class_name: "Employee", optional: true
  belongs_to :helper_c, class_name: "Employee", optional: true
  belongs_to :trainee, class_name: "Employee", optional: true
  belongs_to :plan, optional: true
  belongs_to :plan_modification_reason, optional: true
  delegate :waste_type, to: :plan, allow_nil: true
  delegate :route_type, to: :plan, allow_nil: true
  delegate :start_description, to: :plan, allow_nil: true, prefix: true
  delegate :tipping_description, to: :plan, allow_nil: true, prefix: true
  delegate :no_employee_type_restriction, to: :plan, allow_nil: true
  has_many :plan_occurrence_exceptions, dependent: :destroy
  has_one :schedule, dependent: :destroy

  validates :date, presence: true
  validates :helper_number, numericality: {in: 0..3}

  before_save :set_modified
  before_save :set_has_helper_numbers
  after_commit :update_plan_occurrence_exceptions, on: [:create, :update]

  def set_modified
    self.modified = occurrence_modified?
  end

  def set_has_helper_numbers
    self.has_helper_numbers = count_of_helpers >= helper_number
  end

  def display_name
    plan&.name || name
  end

  def display_waste_type
    if plan
      plan.waste_type&.description
    else
      "Adhoc"
    end
  end

  def update_plan_occurrence_exceptions
    # Plan occurrence exceptions are transient and so we can delete them all and recreate them
    PlanOccurrenceException.where(plan_occurrence: self).destroy_all

    # do nothing if the occurrence is not active
    return unless active?

    # Get all planned absences in the date range
    planned_absences = PlannedAbsence.where("start_date <= ? AND end_date >= ?", date, date).where(active: true)

    # Create a plan occurrence exception for each planned absence
    planned_absences.each do |planned_absence|
      check_and_create_plan_occurrence_exception(planned_absence) if driver_id == planned_absence.employee_id
      check_and_create_plan_occurrence_exception(planned_absence) if helper_a_id == planned_absence.employee_id
      check_and_create_plan_occurrence_exception(planned_absence) if helper_b_id == planned_absence.employee_id
      check_and_create_plan_occurrence_exception(planned_absence) if helper_c_id == planned_absence.employee_id
    end
  end

  def count_of_helpers
    helpers = 0
    helpers += 1 if helper_a_id.present?
    helpers += 1 if helper_b_id.present?
    helpers += 1 if helper_c_id.present?
    helpers
  end

  private

  def occurrence_modified?
    return false if plan.nil?

    plan.vehicle != vehicle ||
      plan.driver != driver ||
      plan.helper_a != helper_a ||
      plan.helper_b != helper_b ||
      plan.helper_c != helper_c ||
      plan.helper_number != helper_number
  end

  def check_and_create_plan_occurrence_exception(planned_absence)
    # Check if the plan occurrence is already covered by an exception
    return if PlanOccurrenceException.where(plan_occurrence: self, planned_absence: planned_absence).exists?

    # Create the exception
    PlanOccurrenceException.create!(plan_occurrence: self, planned_absence: planned_absence)
  end
end
