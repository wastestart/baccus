class Plan < ApplicationRecord
  has_paper_trail
  belongs_to :route_type
  belongs_to :waste_type
  belongs_to :location
  belongs_to :vehicle, optional: true
  belongs_to :driver, class_name: "Employee", optional: true
  belongs_to :helper_a, class_name: "Employee", optional: true
  belongs_to :helper_b, class_name: "Employee", optional: true
  belongs_to :helper_c, class_name: "Employee", optional: true
  belongs_to :frequency_type
  has_many :plan_occurrences, dependent: :destroy

  validates :name, presence: true
  validates :start_date, presence: true
  validates :helper_number, numericality: { in: 0..3 }

  acts_as_list scope: [:location_id, :day_of_week]
  
  before_save :update_day_of_week
  after_commit :schedule_update_plan_occurrences, on: [:create, :update]

  def update_day_of_week
    self.day_of_week = self.start_date.cwday
  end

  def update_plan_occurrences
    weeks_in_advance = Organisation.first&.build_in_advance_weeks || 26
    start_date = Date.today - 1.weeks
    end_date = Date.today + weeks_in_advance.weeks
    start_date.upto(end_date) do |date|
      next unless active_on_date?(date)

      if has_plan_occurrence_for_date?(date)
        update_plan_occurrence_for_date(date)
      else
        create_plan_occurrence_if_required(date)
      end
    end
  end

  def schedule_update_plan_occurrences
    UpdatePlanOccurrencesJob.perform_later(self.id)
  end

  def active_on_date?(date)
    if start_date && end_date
      date >= start && date <= end_date
    elsif start_date
      date >= start_date
    elsif end_date
      date <= end_date
    else
      true
    end
  end

  def has_plan_occurrence_for_date?(date)
    PlanOccurrence.where(plan_id: self.id, date: date).exists?
  end

  def create_plan_occurrence_if_required(date)
    if self.frequency_type.description == "Weekly"
      if date.wday == self.start_date.wday
        self.create_plan_occurrence_for_date(date)
      end
    elsif self.frequency_type.description == "Fortnightly"
      if date.wday == self.start_date.wday && date.cweek % 2 == self.start_date.cweek % 2
        self.create_plan_occurrence_for_date(date)
      end
    end  
  end

  def create_plan_occurrence_for_date(date)
    return nil if PlanOccurrence.where(plan_id: self.id, date: date).exists?
    
    PlanOccurrence.create(plan_id: self.id, 
                          vehicle_id: self.vehicle_id,
                          location_id: self.location_id,
                          driver_id: self.driver_id, 
                          helper_a_id: self.helper_a_id, 
                          helper_b_id: self.helper_b_id, 
                          helper_c_id: self.helper_c_id,
                          position: self.position,
                          helper_number: self.helper_number,
                          date: date) 
  end

  def update_plan_occurrence_for_date(date)
    PlanOccurrence.where(plan_id: self.id, date: date).each do |plan_occurrence|
      if plan_occurrence.plan_modification_reason && !plan_occurrence.plan_modification_reason.overrideable
        plan_occurrence.update(position: self.position)
        next
      end

      plan_occurrence.update(vehicle_id: self.vehicle_id,
                            driver_id: self.driver_id, 
                            location_id: self.location_id,                            
                            helper_a_id: self.helper_a_id, 
                            helper_b_id: self.helper_b_id, 
                            position: self.position,
                            helper_number: self.helper_number,
                            helper_c_id: self.helper_c_id)
    end
  end

end
