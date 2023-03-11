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
      Reports::WeeklySchedule.run(params)
    when ReportSection::REPORT_SECTION_DAILY_SCHEDULE
      run_daily_schedule(params)
    when ReportSection::REPORT_SECTION_DAILY_SCHEDULE_LARGE
      run_daily_schedule(params)    
    when ReportSection::REPORT_SECTION_WEEKLY_SCHEDULE_LARGE
      Reports::WeeklySchedule.run(params)
    when ReportSection::REPORT_SECTION_UPCOMING_ABSENCES
      Reports::Absence.run(params)
    when ReportSection::REPORT_SECTION_WEEKLY_SCHEDULE_KPI
      Reports::ScheduleTimeLog.run_weekly(params)
    when ReportSection::REPORT_SECTION_DAILY_SCHEDULE_KPI
      Reports::ScheduleTimeLog.run_daily(params)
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
      Reports::WeeklySchedule.subtitle(params)
    when ReportSection::REPORT_SECTION_DAILY_SCHEDULE
      self.subtitle
    when ReportSection::REPORT_SECTION_DAILY_SCHEDULE_LARGE
      self.subtitle
    when ReportSection::REPORT_SECTION_WEEKLY_SCHEDULE_LARGE
      Reports::WeeklySchedule.subtitle(params)
    when ReportSection::REPORT_SECTION_UPCOMING_ABSENCES
      Reports::Absence.subtitle(params)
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
end
