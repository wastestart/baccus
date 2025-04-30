class AbsenceCalendar::Calendar < BaseCalendar
  attr_accessor :weeks_absences, :absences, :route_type_id

  def initialize(year, month, location_id: nil, restricted_locations: [], route_type_id: nil)
    super(year, month, location_id: location_id, restricted_locations: restricted_locations)
    @route_type_id = route_type_id
    set_absences
    build_week_absences
  end

  def absences_for_date(date)
    absences = []
    week_index, day_index = week_split_index(date)
    return absences if week_index.nil? || day_index.nil?

    @weeks_absences[week_index].each do |row|
      absences << row.slots[day_index]
    end
    absences
  end

  private

  def build_week_absences
    @weeks_absences = []
    @weeks_absences << build_week_absence(1)
    @weeks_absences << build_week_absence(2)
    @weeks_absences << build_week_absence(3)
    @weeks_absences << build_week_absence(4)
    @weeks_absences << build_week_absence(5)
    @weeks_absences << build_week_absence(6)
  end

  def build_week_absence(week_number)
    target_week = week_split[week_number - 1]

    week_absences = []
    week_absences << AbsenceCalendar::Row.new(target_week[0], target_week[6])
    @absences.select { |absence| absence.start_date <= target_week[6] && absence.end_date >= target_week[0] }.each do |absence|
      slot_found = false
      week_absences.each do |row|
        slot_found = row.slot_in_absence?(absence)
        break if slot_found
      end

      next if slot_found

      week_absences << AbsenceCalendar::Row.new(target_week[0], target_week[6], absence)
    end

    week_absences
  end

  def set_absences
    query = PlannedAbsence.eager_load(:employee, :duty_type).where("start_date <= ? AND end_date >= ?", last_date, first_date).where(active: true)
    query = query.where("employees.location_id = ?", location_id) if location_id.present? && location_id != 0
    query = query.where("employees.location_id IN (?)", restricted_locations) if restricted_locations.compact.any?
    query = query.where("? = ANY(employees.restricted_route_types)", route_type_id) if route_type_id.present? && route_type_id != 0
    @absences = query.order(:start_date)
  end
end
