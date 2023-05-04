class Reports::TimeLogAbsenceException < Reports::Base
  attr_accessor :name, :date, :location, :duty_type, :hours_worked, :other_absence_recorded, :other_absence_type, :notes

  def self.run(params)
    param_year = self.param_year(params)
    param_month = self.param_month(params)
    param_location = self.param_location(params)
    view_start = Date.new(param_year, param_month, 1)
    view_end = view_start.end_of_month
    time_logs = []
    query = TimeLogAbsenceNoPlannedAbsence.where("date <= ? AND date >= ?", view_end, view_start)
    query = query.where(location_id: param_location.id) if param_location.present?
    query.each do |time_log|
      time_logs << Reports::TimeLogAbsenceException.new(name: time_log.name,
                                                        date: time_log.date.strftime("%d/%m/%Y"),
                                                        location: time_log.location,
                                                        duty_type: time_log.duty_type,
                                                        hours_worked: time_log.hours_worked,
                                                        other_absence_recorded: time_log.other_absence_recorded,
                                                        other_absence_type: time_log.other_absence_type,
                                                        notes: time_log.notes
                                                        )
    end
    time_logs
  end
end