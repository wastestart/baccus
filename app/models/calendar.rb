class Calendar < BaseCalendar
  attr_accessor :plan_occurrences, :schedules, :time_logs

  def initialize(year, month, location_id: nil)
    super

    query_plan_occurrences = PlanOccurrence.where(active: true)
    query_plan_occurrences = query_plan_occurrences.where(location: location_id) if location_id.present? && location_id != 0
    query_schedule = Schedule.where(active: true)
    query_schedule = query_schedule.where(location: location_id) if location_id.present? && location_id != 0
    query_time_log = TimeLog
    query_time_log = query_time_log.where(location: location_id) if location_id.present? && location_id != 0

    @plan_occurrences = query_plan_occurrences.where("date >= ? AND date <= ?", first_date, last_date).select(:date, "COUNT(modified or NULL) as modified_count", "COUNT(id) as total_count, COUNT(driver_id) AS driver_count, COUNT(vehicle_id) AS vehicle_count, SUM(CASE WHEN has_helper_numbers THEN 0 ELSE 1 END) AS helper_exception_count, SUM(plan_occurrence_exceptions_count) AS exceptions_count").group(:date)
    @schedules = query_schedule.where(active: true).where("date >= ? AND date <= ?", first_date, last_date).select(:date, "COUNT(id) as total_count, COUNT(driver_id) AS driver_count, COUNT(vehicle_id) AS vehicle_count, SUM(CASE WHEN has_helper_numbers THEN 0 ELSE 1 END) AS helper_exception_count, SUM(schedule_exceptions_count) AS exceptions_count").group(:date)
    @time_logs = query_time_log.where("date >= ? AND date <= ?", first_date, last_date)    
  end
end