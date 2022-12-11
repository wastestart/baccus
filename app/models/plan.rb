class Plan < ApplicationRecord
  belongs_to :route_type
  belongs_to :waste_type
  belongs_to :location
  belongs_to :vehicle, optional: true
  belongs_to :driver, class_name: "Employee", optional: true
  belongs_to :helper_a, class_name: "Employee", optional: true
  belongs_to :helper_b, class_name: "Employee", optional: true
  belongs_to :helper_c, class_name: "Employee", optional: true
  belongs_to :frequency_type

  validates :name, presence: true

  has_many :plan_occurences, dependent: :destroy

  after_commit :schedule_update_plan_occurrences, on: [:create, :update]

  def self.update_plan_occurences
    weeks_in_advance = Organisation.first&.build_in_advance_weeks || 26
    start_date = Date.today - 1.weeks
    end_date = Date.today + weeks_in_advance.weeks
    plans = Plan.where(active: true)
    plans.each do |plan|
      start_date.upto(end_date) do |date|
        next unless plan.active_on_date?(date)

        if plan.frequency_type.description == "Weekly"
          if date.wday == plan.start.wday
            plan.create_plan_occurrence_for_date(date)
          end
        elsif plan.frequency_type.description == "Fortnightly"
          if date.wday == plan.start.wday && date.cweek % 2 == plan.start.cweek % 2
            plan.create_plan_occurrence_for_date(date)
          end
        end
      end
    end
  end

  def schedule_update_plan_occurrences
    UpdatePlanOccurrencesJob.perform_later
  end

  def active_on_date?(date)
    if start && self.end
      date >= start && date <= self.end
    elsif start
      date >= start
    elsif self.end
      date <= self.end
    else
      true
    end
  end  

  def create_plan_occurrence_for_date(date)
    return nil if PlanOccurrence.where(plan_id: self.id, date: date).exists?
    
    PlanOccurrence.create(plan_id: self.id, 
                         vehicle_id: self.vehicle_id,
                         driver_id: self.driver_id, 
                         helper_a_id: self.helper_a_id, 
                         helper_b_id: self.helper_b_id, 
                         helper_c_id: self.helper_c_id,
                         date: date) 
  end

end
