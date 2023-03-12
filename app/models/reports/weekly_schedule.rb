class Reports::WeeklySchedule
  attr_accessor :id, :day_1, :day_2, :day_3, :day_4, :day_5, :day_6, :day_7, :row_color

  def initialize(id:, day_1: nil, day_2: nil, day_3: nil, day_4: nil, day_5: nil, day_6: nil, day_7: nil, row_color: nil)
    @id = id
    @day_1 = day_1
    @day_2 = day_2
    @day_3 = day_3
    @day_4 = day_4
    @day_5 = day_5
    @day_6 = day_6
    @day_7 = day_7
    @row_color = row_color
  end

  def self.run(params)
    date = params[:report_parameters][:date].to_date
    location = Location.find_by(id: params[:report_parameters][:location_id]) 
    route_type = RouteType.find_by(id: params[:report_parameters][:route_type_id])
    schedules = []
    7.times do |i|
      query = Schedule.eager_load(:vehicle, :driver, :helper_a, :helper_b, :helper_c, :route_type, plan_occurrence: [plan: :waste_type]).where(date: date + i.days)
      query = query.where(location_id: location.id) if location.present?
      query = query.where(route_type_id: route_type.id) if route_type.present?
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
      positions.sort_by! {|u| u || 0}.each do |position| 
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
    location = Location.find_by(id: params[:report_parameters][:location_id])
    location_name = location.present? ? location.name : "All Locations"
    route_type = RouteType.find_by(id: params[:report_parameters][:route_type_id])
    route_type_name = route_type.present? ? "(#{route_type.description})" : ""
    "#{date.strftime("%d/%m/%Y")} to #{(date + 6.days).strftime("%d/%m/%Y")} for #{location_name} #{route_type_name}"
  end

  private 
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
        schedule = schedules[i].select { |s| s.position == position }.each do |schedule|
          next if schedule.nil? || schedule.route_type.nil? || schedule.route_type.color.nil?
          row_color = schedule.route_type.color.tr('#', '')
          break
        end
        break if row_color.present?
      end
      row_color
    end
end