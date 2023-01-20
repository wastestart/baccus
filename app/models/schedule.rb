class Schedule < ApplicationRecord
  has_paper_trail
  belongs_to :plan_occurrence, optional: true
  belongs_to :vehicle, optional: true
  belongs_to :location
  belongs_to :driver, class_name: 'Employee', optional: true
  belongs_to :helper_a, class_name: 'Employee', optional: true
  belongs_to :helper_b, class_name: 'Employee', optional: true
  belongs_to :helper_c, class_name: 'Employee', optional: true
  belongs_to :plan_modification_reason, optional: true
  delegate :plan, to: :plan_occurrence, allow_nil: true
  delegate :waste_type, to: :plan, allow_nil: true
  delegate :route_type, to: :plan, allow_nil: true
  has_many :time_log_entries, dependent: :destroy

  validates :date, presence: true
  validates :helper_number, numericality: { in: 0..3 }

  before_save :set_has_helper_numbers
  after_commit :create_time_log_entries, on: [:create, :update]


  def set_has_helper_numbers
    self.has_helper_numbers = self.count_of_helpers >= self.helper_number
  end

  def create_time_log_entries
    time_log = TimeLog.find_or_create_by(date: date, location: location)

    organisation = Organisation.first

    create_update_time_log_entry_for(time_log, driver, organisation.driver_employee_role, organisation.working_duty_type) if driver.present?
    create_update_time_log_entry_for(time_log, helper_a, organisation.helper_employee_role, organisation.working_duty_type) if helper_a.present?
    create_update_time_log_entry_for(time_log, helper_b, organisation.helper_employee_role, organisation.working_duty_type) if helper_b.present?
    create_update_time_log_entry_for(time_log, helper_c, organisation.helper_employee_role, organisation.working_duty_type) if helper_c.present?
  end

  def display_name
    # when we create schedule now we populate name with plan_occurrence.display_name so we can use that
    name
  end

  def display_waste_type
    if plan_occurrence && plan_occurrence.plan
      plan_occurrence.plan.waste_type&.description
    else
      "Adhoc"
    end  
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
    helpers+=1 if helper_a.present?
    helpers+=1 if helper_b.present?
    helpers+=1 if helper_c.present?
    helpers
  end

  private 

  def create_update_time_log_entry_for(time_log, employee, role, duty_type)
    # If schedule changed date for operational reasons update the time log entry to new time log, otherwise create new time log entry
    time_log_entry = TimeLogEntry.find_by(schedule: self, employee: employee)
    if time_log_entry.present?
      time_log_entry.update(time_log: time_log)
    else
      TimeLogEntry.create(time_log: time_log, schedule: self, employee: employee, employee_role: role, duty_type: duty_type)
    end
  end
end
