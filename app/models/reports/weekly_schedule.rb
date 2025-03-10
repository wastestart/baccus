class Reports::WeeklySchedule
  include ActiveModel::Model
  attr_accessor :id, :day_1, :day_2, :day_3, :day_4, :day_5, :day_6, :day_7, :row_color

  def self.run(params)
    date = params[:report_parameters][:date].to_date

    locations = find_locations(params)
    route_types = find_route_types(params)

    schedules = []
    7.times do |i|
      query = Schedule.eager_load(:vehicle, :driver, :helper_a, :helper_b, :helper_c, :route_type, plan_occurrence: [plan: :waste_type]).where(date: date + i.days)
      query = query.where(location_id: locations.pluck(:id)) if locations.present?
      query = query.where(route_type_id: route_types.pluck(:id)) if route_types.present?
      query = query.where(active: true)
      query = query.where(location_id: Current.user.restricted_locations) if Current.user.has_restricted_locations?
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
      positions.sort_by! { |u| u || 0 }.each do |position|
        rows << Reports::WeeklySchedule.new(id: 2,
          row_color: row_color(schedules, position),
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

  def self.subtitle(params)
    date = params[:report_parameters][:date].to_date
    locations = find_locations(params)
    location_name = locations.present? ? locations.map(&:name).join(", ") : "All Locations"
    route_types = find_route_types(params)
    route_type_name = route_types.present? ? "(#{route_types.map(&:description).join(", ")})" : ""
    "#{date.strftime("%d/%m/%Y")} to #{(date + 6.days).strftime("%d/%m/%Y")} for #{location_name} #{route_type_name}"
  end

  def self.weekly_schedule_cell(schedules, position)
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

  def self.row_color(schedules, position)
    row_color = nil
    7.times do |i|
      schedules[i].select { |s| s.position == position }.each do |schedule|
        next if schedule.nil? || schedule.route_type.nil? || schedule.route_type.color.nil?
        row_color = schedule.route_type.color.tr("#", "")
        break
      end
      break if row_color.present?
    end
    row_color
  end

  def self.find_locations(params)
    location_ids = [params[:report_parameters][:location_id]].compact.flatten
    location_ids = location_ids.flatten.reject(&:empty?) if location_ids.is_a?(Array) && location_ids.all? { |id| id.is_a?(String) }
    Location.where(id: location_ids)
  end

  def self.find_route_types(params)
    route_type_ids = [params[:report_parameters][:route_type_id]].compact.flatten
    route_type_ids = route_type_ids.flatten.reject(&:empty?) if route_type_ids.present? && route_type_ids.is_a?(Array) && route_type_ids.all? { |id| id.is_a?(String) }
    RouteType.where(id: route_type_ids)
  end
end
