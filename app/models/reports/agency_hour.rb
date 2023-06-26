class Reports::AgencyHour
  include ActiveModel::Model
  attr_accessor :employee_id, :name, :date, :start_time, :end_time, :hours_worked, :agreed_min_hours, :week_total, :week_no, :role

  def self.run(params)
    start_date = params[:report_parameters][:start_date].to_date
    end_date = params[:report_parameters][:end_date].to_date
    agency_hours = AgencyEmplyoeeHour
    agency_hours = agency_hours.where(location_id: params[:report_parameters][:location_id]) if params[:report_parameters][:location_id].present?
    agency_hours = agency_hours.where("date >= ? AND date <= ?", start_date, end_date).order(:employee_id, :date)
    last_employee_id = agency_hours.first&.employee_id
    total_hours = 0
    rows = []

    agency_hours.each do |agency_hour|
      if last_employee_id == agency_hour.employee_id
        rows.last.week_total = nil if rows.last.present?
        total_hours += agency_hour.agreed_min_hours || agency_hour.hours_worked 
      else 
        total_hours = agency_hour.agreed_min_hours || agency_hour.hours_worked
      end

      total_hours_display = last_employee_id == agency_hour.employee_id 

      rows << Reports::AgencyHour.new(employee_id: agency_hour.employee_id, 
                                      date: agency_hour.date.strftime("%d/%m/%Y"), 
                                      name: agency_hour.name,
                                      role: agency_hour.role,
                                      week_no: agency_hour.date.cweek,
                                      start_time: agency_hour.start_time.strftime("%H:%M:%S"),
                                      end_time: agency_hour.end_time.strftime("%H:%M:%S"),   
                                      hours_worked: agency_hour.hours_worked,
                                      agreed_min_hours: agency_hour.agreed_min_hours,
                                      week_total: total_hours)


      last_employee_id = agency_hour.employee_id
    end           
    rows
  end
end