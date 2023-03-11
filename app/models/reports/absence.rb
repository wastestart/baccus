class Reports::Absence
  attr_accessor :id, :name, :location, :absence_type, :start_date, :end_date

  def initialize(id:, name:, location:, absence_type:, start_date:, end_date:)
    @id = id
    @name = name
    @location = location
    @absence_type = absence_type
    @start_date = start_date
    @end_date = end_date
  end

  def self.run(params)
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

  def self.subtitle(params)
    date = params[:report_parameters][:date].to_date
    location = Location.find_by(id: params[:report_parameters][:location_id])
    location_name = location.present? ? location.name : "All Locations"
    "From #{date.strftime("%d/%m/%Y")} for #{location_name}"
  end
end