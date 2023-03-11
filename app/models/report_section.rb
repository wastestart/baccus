class ReportSection < ApplicationRecord
  has_paper_trail
  REPORT_SECTION_MONTHLY_PAYROLL_SUMMARY = 1
  REPORT_SECTION_TIME_LOGS = 2
  REPORT_SECTION_ADJUSTMENTS = 3
  REPORT_SECTION_WEEKLY_SCHEDULE = 4
  REPORT_SECTION_DAILY_SCHEDULE = 5
  REPORT_SECTION_DAILY_SCHEDULE_LARGE = 6
  REPORT_SECTION_WEEKLY_SCHEDULE_LARGE = 7
  REPORT_SECTION_UPCOMING_ABSENCES = 8
  REPORT_SECTION_WEEKLY_SCHEDULE_KPI = 9
  REPORT_SECTION_DAILY_SCHEDULE_KPI = 10
  belongs_to :report

  acts_as_list scope: :report

  def run(params)
    case id
    when ReportSection::REPORT_SECTION_MONTHLY_PAYROLL_SUMMARY
      Reports::EmployeePayrollSummary.run(params)
    when ReportSection::REPORT_SECTION_TIME_LOGS
      Reports::EmployeeTimeLog.run(params)
    when ReportSection::REPORT_SECTION_ADJUSTMENTS
      Reports::EmployeeAdjustment.run(params)
    when ReportSection::REPORT_SECTION_WEEKLY_SCHEDULE
      run_weekly_schedule(params)
    when ReportSection::REPORT_SECTION_DAILY_SCHEDULE
      run_daily_schedule(params)
    when ReportSection::REPORT_SECTION_DAILY_SCHEDULE_LARGE
      run_daily_schedule(params)    
    when ReportSection::REPORT_SECTION_WEEKLY_SCHEDULE_LARGE
      run_weekly_schedule(params)
    when ReportSection::REPORT_SECTION_UPCOMING_ABSENCES
      run_upcoming_absences(params)
    when ReportSection::REPORT_SECTION_WEEKLY_SCHEDULE_KPI
      run_weekly_schedule_kpi(params)
    when ReportSection::REPORT_SECTION_DAILY_SCHEDULE_KPI
      run_daily_schedule_kpi(params)
    end
  end

  def footers(params)
    case id
    when ReportSection::REPORT_SECTION_MONTHLY_PAYROLL_SUMMARY
      nil
    when ReportSection::REPORT_SECTION_TIME_LOGS
      nil
    when ReportSection::REPORT_SECTION_ADJUSTMENTS
      nil
    when ReportSection::REPORT_SECTION_WEEKLY_SCHEDULE
      nil
    when ReportSection::REPORT_SECTION_DAILY_SCHEDULE
      run_daily_schedule(params) unless @footers.present?
      @footers
    when ReportSection::REPORT_SECTION_DAILY_SCHEDULE_LARGE
      run_daily_schedule(params) unless @footers.present?
      @footers
    when ReportSection::REPORT_SECTION_WEEKLY_SCHEDULE_LARGE
      nil
    when ReportSection::REPORT_SECTION_UPCOMING_ABSENCES
      nil
    when ReportSection::REPORT_SECTION_WEEKLY_SCHEDULE_KPI
      nil
    end
  end

  def display_subtitle(params)
    case id
    when ReportSection::REPORT_SECTION_MONTHLY_PAYROLL_SUMMARY
      self.subtitle
    when ReportSection::REPORT_SECTION_TIME_LOGS
      self.subtitle
    when ReportSection::REPORT_SECTION_ADJUSTMENTS
      self.subtitle
    when ReportSection::REPORT_SECTION_WEEKLY_SCHEDULE
      subtitle_weekly_schedule(params)
    when ReportSection::REPORT_SECTION_DAILY_SCHEDULE
      self.subtitle
    when ReportSection::REPORT_SECTION_DAILY_SCHEDULE_LARGE
      self.subtitle
    when ReportSection::REPORT_SECTION_WEEKLY_SCHEDULE_LARGE
      subtitle_weekly_schedule(params)
    when ReportSection::REPORT_SECTION_UPCOMING_ABSENCES
      subtitle_upcoming_absences(params)
    when ReportSection::REPORT_SECTION_WEEKLY_SCHEDULE_KPI
      self.subtitle
    when ReportSection::REPORT_SECTION_DAILY_SCHEDULE_KPI
      self.subtitle
    end      
  end

  def surpress_title 
    group_field.present? && break_on_group
  end

  def display_group_title
    group_field.present? && !break_on_group
  end  

  private 

  def run_weekly_schedule(params)
    date = params[:report_parameters][:date].to_date
    location = Location.find_by(id: params[:report_parameters][:location_id]) 
    route_type = RouteType.find_by(id: params[:report_parameters][:route_type_id])
    schedules = []
    7.times do |i|
      query = Schedule.eager_load(:vehicle, :driver, :helper_a, :helper_b, :helper_c, plan_occurrence: [plan: :waste_type]).where(date: date + i.days)
      query = query.where(location_id: location.id) if location.present?
      query = query.where(route_type_id: route_type.id) if route_type.present?
      schedules << query.order(:position)
    end      

    days = []
    7.times do |i|
      days << "<b>#{(date + i.days).strftime("%A %d")}</b>"
    end

    rows = []
    rows << Reports::WeeklySchedule.new(id: 1, day_1: days[0], day_2: days[1], day_3: days[2], day_4: days[3], day_5: days[4], day_6: days[5], day_7: days[6])
    unless schedules.flatten.empty?
      positions = schedules.flatten.map(&:position).uniq
      positions.sort_by! {|u| u || 0}.each do |position| 
        rows << Reports::WeeklySchedule.new(id: 2, 
                                            day_1: weekly_schedule_cell(schedules[0], position),
                                            day_2: weekly_schedule_cell(schedules[1], position),
                                            day_3: weekly_schedule_cell(schedules[2], position),
                                            day_4: weekly_schedule_cell(schedules[3], position),
                                            day_5: weekly_schedule_cell(schedules[4], position),
                                            day_6: weekly_schedule_cell(schedules[5], position),
                                            day_7: weekly_schedule_cell(schedules[6], position))
      end  
    end                                     
    rows
  end

  def weekly_schedule_cell(schedules, position)
    cell = ""
    schedules.select { |s| s.position == position }.each do |schedule|
      cell += "<color rgb='4772ED'><b>#{schedule.name}</b></color>
      <color rgb='047229'>V: #{schedule.vehicle&.registration_no}</color>
      D: #{schedule.driver&.name}
      H: #{schedule.display_helpers}
      "      
    end
    cell.strip
  end

  def subtitle_weekly_schedule(params)
    date = params[:report_parameters][:date].to_date
    location = Location.find_by(id: params[:report_parameters][:location_id])
    location_name = location.present? ? location.name : "All Locations"
    route_type = RouteType.find_by(id: params[:report_parameters][:route_type_id])
    route_type_name = route_type.present? ? "(#{route_type.description})" : ""
    "#{date.strftime("%d/%m/%Y")} to #{(date + 6.days).strftime("%d/%m/%Y")} for #{location_name} #{route_type_name}"
  end

  def subtitle_upcoming_absences(params)
    date = params[:report_parameters][:date].to_date
    location = Location.find_by(id: params[:report_parameters][:location_id])
    location_name = location.present? ? location.name : "All Locations"
    "From #{date.strftime("%d/%m/%Y")} for #{location_name}"
  end

  def run_daily_schedule(params)
    @footers = []
    start_date = params[:report_parameters][:start_date].to_date
    end_date = params[:report_parameters][:end_date].to_date
    route_type = RouteType.find_by(id: params[:report_parameters][:route_type_id])
    schedules = Schedule.eager_load(:vehicle, :driver, :helper_a, :helper_b, :helper_c, plan_occurrence: [plan: :waste_type])
    schedules = schedules.where(location_id: params[:report_parameters][:location_id]) if params[:report_parameters][:location_id].present?
    schedules = schedules.where(route_type_id: route_type.id) if route_type.present?
    schedules = schedules.where("schedules.date >= ? AND schedules.date <= ?", start_date, end_date).order(:date, :position)
    rows = []

    schedules.each do |schedule|
      waste_type = schedule.plan_occurrence.present? ? schedule.plan_occurrence.plan.waste_type.description : "Ad Hoc"
      schedule_date = "#{schedule.date.strftime("%A %d %B %Y")} - #{schedule.location&.name}"
      schedule_date = "#{schedule_date} (#{route_type.description})" if route_type.present?
      rows << Reports::DailySchedule.new(id: schedule.id, 
                                         schedule_date: schedule_date, 
                                         name: schedule.name,
                                         vehicle: schedule.vehicle&.registration_no,
                                         driver: schedule.driver&.name,
                                         helper_a: schedule.helper_a&.name,
                                         helper_b: schedule.helper_b&.name,
                                         helper_c: schedule.helper_c&.name,
                                         waste_type: waste_type)

      unless @footers.any? {|f| f[:name] == schedule_date}      
        schedule_maintenance = ScheduleMaintenance.where(date: schedule.date, location_id: schedule.location_id).first
        off_roads = schedule_maintenance&.off_road_vehicle_registration_nos || ""
        spare_commercials = schedule_maintenance&.spare_commercial_vehicle_registration_nos || ""
        spare_domestics = schedule_maintenance&.spare_domestic_vehicle_registration_nos || ""
        spare_drivers = schedule_maintenance&.spare_driver_names || ""
        spare_helpers = schedule_maintenance&.spare_helper_names || ""
        @footers << {name: schedule_date, 
                     top_title: "Subject to Operational Requirements",
                     title: "Maintenance Details for #{schedule_date}", 
                     widths: [100, 659],
                     array: [
                            ["<b>On Call:</b>", schedule_maintenance&.on_call_notes],
                            ["<b>Off Road:</b>", off_roads], 
                            ["<b>Spare Commercial:</b>", spare_commercials],
                            ["<b>Spare Domestic:</b>", spare_domestics],                          
                            ["<b>Spare Drivers:</b>", spare_drivers],                          
                            ["<b>Spare Helpers:</b>", spare_helpers]]
                            }
      
      end                                                                  
    end
    rows
  end

  def run_upcoming_absences(params)
    date = params[:report_parameters][:date].to_date
    location = Location.find_by(id: params[:report_parameters][:location_id]) 
    upcoming_absences = PlannedAbsence.eager_load(:duty_type, employee: [:location]).where("end_date >= ?", date)
    upcoming_absences = upcoming_absences.where("employees.location_id = ?", location.id) if location.present?
    upcoming_absences = upcoming_absences.order(:start_date)

    rows = []
    upcoming_absences.each do |absence|
      rows << Reports::Absence.new(id: absence.id, 
                                  name: absence.employee.name,
                                  start_date: absence.start_date.strftime("%d/%m/%Y"),
                                  end_date: absence.end_date.strftime("%d/%m/%Y"),
                                  location: absence.employee.location&.name,
                                  absence_type: absence.duty_type.description)
    end
    rows
  end

  def run_weekly_schedule_kpi(params)
    start_date = params[:report_parameters][:start_date].to_date
    end_date = params[:report_parameters][:end_date].to_date
    query = ScheduleTimeLogsSummary.where("date >= ? AND date <= ?", start_date, end_date)
    query = query.where(location_id: params[:report_parameters][:location_id]) if params[:report_parameters][:location_id].present?
    query = query.where(route_type_id: params[:report_parameters][:route_type_id]) if params[:report_parameters][:route_type_id].present?
    schedules = query.select("MIN(id) as id, 
                                                MIN(date) as from_date, 
                                                MAX(date) as to_date,
                                                name, waste_type, 
                                                route_type, 
                                                location, 
                                                min(week_no) as week_no, 
                                                sum(total_hours) as total_hours,
                                                sum(driver_hours) as driver_hours, 
                                                sum(helper_hours) as helper_hours, 
                                                sum(agency_hours) as agency_hours, 
                                                sum(trainee_hours) as trainee_hours,
                                                COUNT(id) as total_schedules, 
                                                SUM(time_log_entries_count) as total_time_logs, 
                                                SUM(completed_time_log_entries) as total_completed_time_logs").group(
      "name, waste_type, route_type, location").order("name")

    rows = []
    schedules.each do |schedule|
      completed = schedule.total_time_logs.to_i == schedule.total_completed_time_logs.to_i ? "Yes" : "No"
      rows << Reports::ScheduleTimeLog.new(id: 
                                           schedule.id, 
                                           name: schedule.name,
                                           from_date: schedule.from_date.strftime("%d/%m/%Y"),
                                           to_date: schedule.to_date.strftime("%d/%m/%Y"),
                                           waste_type: schedule.waste_type,
                                           route_type: schedule.route_type,
                                           location: schedule.location,
                                           week_no: schedule.week_no.to_i,
                                           total_hours: schedule.total_hours,
                                           driver_hours: schedule.driver_hours,
                                           helper_hours: schedule.helper_hours,
                                           agency_hours: schedule.agency_hours,
                                           trainee_hours: schedule.trainee_hours,
                                           total_schedules: schedule.total_schedules,
                                           total_time_logs: schedule.total_time_logs.to_i,
                                           total_completed_time_logs: schedule.total_completed_time_logs.to_i,
                                           time_completed: completed
                                           )
    end
    rows
  end


  def run_daily_schedule_kpi(params)
    start_date = params[:report_parameters][:start_date].to_date
    end_date = params[:report_parameters][:end_date].to_date
    query = ScheduleTimeLogsSummary
    query = query.where(location_id: params[:report_parameters][:location_id]) if params[:report_parameters][:location_id].present?
    query = query.where(route_type_id: params[:report_parameters][:route_type_id]) if params[:report_parameters][:route_type_id].present?
    query = query.where("name ILIKE ?", "%#{params[:report_parameters][:schedule_name]}%") if params[:report_parameters][:schedule_name].present?
    schedules = query.where("date >= ? AND date <= ?", start_date, end_date).order(date: :asc).order(:name)

    rows = []
    schedules.each do |schedule|
      completed = schedule.time_log_entries_count.to_i == schedule.completed_time_log_entries.to_i ? "Yes" : "No"
      driver_name = schedule.driver_last_name.present? ? "#{schedule.driver_first_name} #{schedule.driver_last_name}" : ""
      rows << Reports::ScheduleTimeLog.new(id: 
                                           schedule.id, 
                                           name: schedule.name,
                                           from_date: schedule.date.strftime("%d/%m/%Y"),
                                           waste_type: schedule.waste_type,
                                           route_type: schedule.route_type,
                                           location: schedule.location,
                                           registration_no: schedule.vehicle_registration,
                                           driver_name: driver_name,
                                           week_no: schedule.week_no.to_i,
                                           total_hours: schedule.total_hours,
                                           driver_hours: schedule.driver_hours,
                                           helper_hours: schedule.helper_hours,
                                           agency_hours: schedule.agency_hours,
                                           trainee_hours: schedule.trainee_hours,
                                           total_time_logs: schedule.time_log_entries_count.to_i,
                                           total_completed_time_logs: schedule.completed_time_log_entries.to_i,
                                           time_completed: completed
                                           )
    end
    rows
  end  
end
