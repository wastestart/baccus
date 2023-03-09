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
end