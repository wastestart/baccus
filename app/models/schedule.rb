class Schedule < ApplicationRecord
  has_paper_trail
  belongs_to :plan_occurrence, optional: true
  belongs_to :vehicle, optional: true
  belongs_to :location
  belongs_to :driver, class_name: "Employee", optional: true
  belongs_to :helper_a, class_name: "Employee", optional: true
  belongs_to :helper_b, class_name: "Employee", optional: true
  belongs_to :helper_c, class_name: "Employee", optional: true
  belongs_to :trainee, class_name: "Employee", optional: true
  belongs_to :plan_modification_reason, optional: true
  belongs_to :waste_type, optional: false
  belongs_to :route_type, optional: false
  delegate :plan, to: :plan_occurrence, allow_nil: true
  has_many :time_log_entries, dependent: :destroy
  has_many :time_logs, through: :time_log_entries
  has_many :schedule_exceptions, dependent: :destroy

  validates :date, presence: true
  validates :helper_number, numericality: {in: 0..3}
  validate :can_set_active_to_false

  before_save :set_has_helper_numbers
  after_commit :create_time_log_entries, on: [:create, :update]
  after_commit :update_schedule_exceptions, on: [:create, :update]

  def set_has_helper_numbers
    self.has_helper_numbers = count_of_helpers >= helper_number
  end

  def create_time_log_entries
    time_log = TimeLog.find_or_create_by(date: date, location: location)

    organisation = Organisation.first

    create_update_time_log_entry_for(time_log, driver, organisation.driver_employee_role, organisation.working_duty_type, organisation.default_break_minutes) if driver.present?
    create_update_time_log_entry_for(time_log, helper_a, organisation.helper_employee_role, organisation.working_duty_type, organisation.default_break_minutes) if helper_a.present?
    create_update_time_log_entry_for(time_log, helper_b, organisation.helper_employee_role, organisation.working_duty_type, organisation.default_break_minutes) if helper_b.present?
    create_update_time_log_entry_for(time_log, helper_c, organisation.helper_employee_role, organisation.working_duty_type, organisation.default_break_minutes) if helper_c.present?
    create_update_time_log_entry_for(time_log, trainee, organisation.trainee_employee_role, organisation.trainee_duty_type, organisation.default_break_minutes) if trainee.present?

    remove_unused_time_log_entries_for_schedule
    remove_time_log_entries_for_deactived_schedules
  end

  def regular_driver
    return nil if plan.nil?

    plan.driver&.name
  end

  def restrict_to_route_types?
    !no_employee_type_restriction
  end

  def display_name
    # when we create schedule now we populate name with plan_occurrence.display_name so we can use that
    name
  end

  def display_waste_type
    waste_type&.description
  end

  def has_time_recorded?
    time_log_entries.any? { |tle| tle.hours_worked.present? }
  end

  def display_helpers
    helpers = []
    helpers << helper_a.name if helper_a.present?
    helpers << helper_b.name if helper_b.present?
    helpers << helper_c.name if helper_c.present?
    helpers.join(", ")
  end

  def count_of_helpers
    helpers = 0
    helpers += 1 if helper_a_id.present?
    helpers += 1 if helper_b_id.present?
    helpers += 1 if helper_c_id.present?
    helpers
  end

  def driver_absent?
    schedule_exceptions.any? { |sc| sc.planned_absence.employee_id == driver_id }
  end

  def helper_a_absent?
    schedule_exceptions.any? { |sc| sc.planned_absence.employee_id == helper_a_id }
  end

  def helper_b_absent?
    schedule_exceptions.any? { |sc| sc.planned_absence.employee_id == helper_b_id }
  end

  def helper_c_absent?
    schedule_exceptions.any? { |sc| sc.planned_absence.employee_id == helper_c_id }
  end

  def employee_on_schedule?(employee)
    driver_id == employee.id || helper_a_id == employee.id || helper_b_id == employee.id || helper_c_id == employee.id || trainee_id == employee.id
  end

  def update_schedule_exceptions
    ScheduleException.where(schedule: self).destroy_all

    return unless active?

    # Get all planned absences in the date range
    planned_absences = PlannedAbsence.where("start_date <= ? AND end_date >= ?", date, date).where(active: true)

    planned_absences.each do |planned_absence|
      check_and_create_schedule_exception(planned_absence) if driver_id == planned_absence.employee_id
      check_and_create_schedule_exception(planned_absence) if helper_a_id == planned_absence.employee_id
      check_and_create_schedule_exception(planned_absence) if helper_b_id == planned_absence.employee_id
      check_and_create_schedule_exception(planned_absence) if helper_c_id == planned_absence.employee_id
    end
  end

  def maintenance_spare_drivers
    # get schedule maintenance for this date and location
    schedule_maintenance = ScheduleMaintenance.find_by(date: date, location: location)
    schedule_maintenance.present? ? schedule_maintenance.spare_drivers.reject { |item| item.nil? } : []
  end

  def maintenance_spare_helpers
    # get schedule maintenance for this date and location
    schedule_maintenance = ScheduleMaintenance.find_by(date: date, location: location)
    schedule_maintenance.present? ? schedule_maintenance.spare_helpers.reject { |item| item.nil? } : []
  end

  def maintenance_spare_employees
    # get schedule maintenance for this date and location
    schedule_maintenance = ScheduleMaintenance.find_by(date: date, location: location)
    schedule_maintenance.present? ? schedule_maintenance.spare_helpers.reject { |item| item.nil? } | schedule_maintenance.spare_drivers.reject { |item| item.nil? } : []
  end

  def maintenance_spare_vehicles
    # get schedule maintenance for this date and location
    schedule_maintenance = ScheduleMaintenance.find_by(date: date, location: location)
    schedule_maintenance.present? ? schedule_maintenance.spare_commercial_vehicles.reject { |item| item.nil? } | schedule_maintenance.spare_domestic_vehicles.reject { |item| item.nil? } : []
  end

  def self.used_employees
    pluck(:driver_id, :helper_a_id, :helper_b_id, :helper_c_id, :trainee_id).flatten.uniq.reject { |item| item.nil? }
  end

  private

  def create_update_time_log_entry_for(time_log, employee, role, duty_type, break_minutes)
    return unless employee.timesheet_required
    # If schedule changed date for operational reasons update the time log entry to new time log, otherwise create new time log entry
    time_log_entry = TimeLogEntry.find_by(schedule: self, employee: employee)
    if time_log_entry.present?
      time_log_entry.update(time_log: time_log)
    else
      time_log_entry = TimeLogEntry.create(time_log: time_log, schedule: self, employee: employee, employee_role: role, duty_type: duty_type, break_minutes: break_minutes)
      # if this employee has time log entries on different schedules on same day and no time recorded then we might remove them
      remove_unused_time_log_entries_for_employee(time_log_entry)
    end
  end

  def remove_unused_time_log_entries_for_employee(time_log_entry)
    # If this employee has time log entries on different schedules on same day and no time recorded then we might remove them
    time_log_entries = TimeLogEntry.eager_load(:schedule).where(employee: time_log_entry.employee_id, time_log: time_log_entry.time_log_id).where.not(id: time_log_entry.id)
    time_log_entries.each do |t|
      next if t.start_time.present? || t.end_time.present? || t.complete

      t.destroy unless t.schedule.driver_id == time_log_entry.employee_id || t.schedule.helper_a_id == time_log_entry.employee_id || t.schedule.helper_b_id == time_log_entry.employee_id || t.schedule.helper_c_id == time_log_entry.employee_id || t.schedule.trainee_id == time_log_entry.employee_id
    end
  end

  def remove_time_log_entries_for_deactived_schedules
    return if active?

    time_log_entries = TimeLogEntry.where(schedule: self)
    time_log_entries.each do |t|
      t.destroy
    end
  end

  def remove_unused_time_log_entries_for_schedule
    # If this schedule has time log entries on different schedules on same day and no time recorded then we might remove them

    time_log_entries = TimeLogEntry.eager_load(:time_log).eager_load(:schedule).where(schedule: self)
    time_log_entries.each do |t|
      next if employee_on_schedule?(t.employee)
      next if t.start_time.present? || t.end_time.present? || t.complete

      on_other_schedule = Schedule.where(date: t.time_log.date).where("driver_id = ? OR helper_a_id = ? OR helper_b_id = ? OR helper_c_id = ? OR trainee_id = ?", t.employee_id, t.employee_id, t.employee_id, t.employee_id, t.employee_id).exists?

      t.destroy if on_other_schedule
    end
  end

  def check_and_create_schedule_exception(planned_absence)
    # Check if the plan occurrence is already covered by an exception
    return if ScheduleException.where(schedule: self, planned_absence: planned_absence).exists?

    # Create the exception
    ScheduleException.create!(schedule: self, planned_absence: planned_absence)
  end

  def can_set_active_to_false
    if active_changed? && !active && has_time_recorded?
      errors.add(:active, "cannot be set to false when the schedule has time recorded")
    end
  end
end
