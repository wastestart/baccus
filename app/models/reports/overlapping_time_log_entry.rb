class Reports::OverlappingTimeLogEntry < Reports::Base
  attr_accessor :name, :date, :location, :duty_type, :schedule, :start_time, :end_time

  def self.run(params)
    param_year = self.param_year(params)
    param_month = self.param_month(params)
    param_location = self.param_location(params)
    view_start = Date.new(param_year, param_month, 1)
    view_end = view_start.end_of_month
    time_logs = []
    query = OverlappingTimeLogEntry.where("date <= ? AND date >= ?", view_end, view_start)
    query = query.where(location_id: param_location.id) if param_location.present?
    query.each do |time_log|
      time_logs << Reports::OverlappingTimeLogEntry.new(name: time_log.name,
                                                        date: time_log.date.strftime("%d/%m/%Y"),
                                                        location: time_log.location,
                                                        duty_type: time_log.duty_type,
                                                        schedule: time_log.schedule,
                                                        start_time: time_log.start_time&.strftime("%H:%M"),
                                                        end_time: time_log.end_time&.strftime("%H:%M")
                                                        )
    end
    time_logs
  end
end