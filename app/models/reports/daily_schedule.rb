class Reports::DailySchedule
  include ActiveModel::Model
  attr_accessor :id, :schedule_date, :name, :waste_type, :vehicle, :driver, :helper_a, :helper_b, :helper_c

  def self.run(params)
    footers = []
    start_date = params[:report_parameters][:start_date].to_date
    end_date = params[:report_parameters][:end_date].to_date
    route_type_ids = params[:report_parameters][:route_type_id]
    route_type_ids = route_type_ids.flatten.reject(&:empty?) if route_type_ids.present? && route_type_ids.is_a?(Array) && route_type_ids.all? { |id| id.is_a?(String) }
    route_types = RouteType.where(id: route_type_ids)

    if params[:report_parameters][:location_id].present?
      location_ids = [params[:report_parameters][:location_id]].compact.flatten
      location_ids = location_ids.flatten.reject(&:empty?) if location_ids.is_a?(Array) && location_ids.all? { |id| id.is_a?(String) }
    end

    schedules = Schedule.eager_load(:vehicle, :driver, :helper_a, :helper_b, :helper_c, :waste_type)
    schedules = schedules.where(active: true)

    schedules = schedules.where(location_id: location_ids) if location_ids.present?

    schedules = schedules.where(route_type_id: route_type_ids) if route_type_ids.present?

    schedules = schedules.where("schedules.date >= ? AND schedules.date <= ?", start_date, end_date).order(:date, :position)
    schedules = schedules.where(location_id: Current.user.restricted_locations) if Current.user.has_restricted_locations?
    rows = []

    schedules.each do |schedule|
      schedule_date = "#{schedule.date.strftime("%A %d %B %Y")} - #{schedule.location&.name}"
      schedule_date = "#{schedule_date} (#{route_types.map(&:description).join(", ")})" if route_types.any?
      rows << Reports::DailySchedule.new(id: schedule.id,
        schedule_date: schedule_date,
        name: schedule.name,
        vehicle: schedule.vehicle&.registration_no,
        driver: schedule.driver&.name,
        helper_a: schedule.helper_a&.name,
        helper_b: schedule.helper_b&.name,
        helper_c: schedule.helper_c&.name,
        waste_type: schedule.waste_type&.description)

      unless footers.any? { |f| f[:name] == schedule_date }
        query = PlannedAbsence.eager_load(:employee, :duty_type).where("start_date <= ? AND end_date >= ? and planned_absences.active = true", schedule.date, schedule.date)
        query = query.where("employees.location_id in (?)", location_ids) if location_ids.present?
        planned_absences = query.order("employees.last_name ASC, employees.first_name ASC")
        absences_names = planned_absences.map { |pa| "#{pa.employee.name} <i>(#{pa.duty_type.description})</i>" }.join(", ")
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
                        ["<b>Absences:</b>", absences_names]
                      ]}
      end
    end
    [rows, footers]
  end
end
