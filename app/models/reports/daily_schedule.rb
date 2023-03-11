class Reports::DailySchedule
  attr_accessor :id, :schedule_date, :name, :waste_type, :vehicle, :driver, :helper_a, :helper_b, :helper_c

  def initialize(id:, schedule_date:, name: nil, waste_type: nil, vehicle: nil, driver: nil, helper_a: nil, helper_b: nil, helper_c: nil)
    @id = id
    @schedule_date = schedule_date
    @name = name
    @waste_type = waste_type
    @vehicle = vehicle
    @driver = driver
    @helper_a = helper_a
    @helper_b = helper_b
    @helper_c = helper_c
  end

  def self.run(params)
    footers = []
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

      unless footers.any? {|f| f[:name] == schedule_date}      
        query = PlannedAbsence.eager_load(:employee, :duty_type).where("start_date <= ? AND end_date >= ?", schedule.date, schedule.date)
        query = query.where("employees.location_id = ?", params[:report_parameters][:location_id]) if params[:report_parameters][:location_id].present?
        planned_absences = query.order("employees.last_name ASC, employees.first_name ASC")
        absences_names = planned_absences.map {|pa| "#{pa.employee.name} <i>(#{pa.duty_type.description})</i>"}.join(", ")
        schedule_maintenance = ScheduleMaintenance.where(date: schedule.date, location_id: schedule.location_id).first
        off_roads = schedule_maintenance&.off_road_vehicle_registration_nos || ""
        spare_commercials = schedule_maintenance&.spare_commercial_vehicle_registration_nos || ""
        spare_domestics = schedule_maintenance&.spare_domestic_vehicle_registration_nos || ""
        spare_drivers = schedule_maintenance&.spare_driver_names || ""
        spare_helpers = schedule_maintenance&.spare_helper_names || ""
        footers << {name: schedule_date, 
                      top_title: "Subject to Operational Requirements",
                      title: "Maintenance Details for #{schedule_date}", 
                      widths: [100, 659],
                      array: [
                            ["<b>On Call:</b>", schedule_maintenance&.on_call_notes],
                            ["<b>Off Road:</b>", off_roads], 
                            ["<b>Spare Commercial:</b>", spare_commercials],
                            ["<b>Spare Domestic:</b>", spare_domestics],                          
                            ["<b>Spare Drivers:</b>", spare_drivers],                          
                            ["<b>Spare Helpers:</b>", spare_helpers],
                            ["<b>Absences:</b>", absences_names]]
                            }
      end                                                                  
    end
    return rows, footers
  end
end