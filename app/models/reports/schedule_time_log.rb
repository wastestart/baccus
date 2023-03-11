class Reports::ScheduleTimeLog
  attr_accessor :id, :name, :location, :waste_type, :route_type, :week_no, :from_date, :to_date, :total_hours, :driver_hours, :helper_hours, :trainee_hours, :agency_hours, 
                :total_schedules, :total_time_logs, :total_completed_time_logs, :time_completed, :driver_name, :registration_no

  def initialize(id:, name:, location:, waste_type:, route_type: nil, week_no: nil, from_date: nil, to_date: nil, total_hours: nil, driver_hours: nil, helper_hours: nil, 
                 trainee_hours: nil, agency_hours: nil, total_schedules: nil, total_time_logs: nil, total_completed_time_logs: nil, time_completed: nil, driver_name: nil, 
                 registration_no: nil)
    @id = id
    @name= name
    @location = location
    @waste_type = waste_type
    @route_type = route_type
    @week_no = week_no
    @from_date = from_date
    @to_date = to_date
    @total_hours = total_hours
    @driver_hours = driver_hours
    @helper_hours = helper_hours
    @trainee_hours = trainee_hours
    @agency_hours = agency_hours
    @total_schedules = total_schedules
    @total_time_logs = total_time_logs
    @total_completed_time_logs = total_completed_time_logs
    @time_completed = time_completed
    @driver_name = driver_name
    @registration_no = registration_no
  end

  def self.run_daily(params)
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

  def self.run_weekly(params)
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
end