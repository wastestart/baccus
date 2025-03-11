# frozen_string_literal: true

module ScheduleConcern
  extend ActiveSupport::Concern

  included do
    helper_method :current_tab, :tab_filters, :tab_hidden_field, :tab_param, :with_tab_param
  end

  def tab_hidden_field
    if current_tab
      ActionController::Base.helpers.hidden_field_tag :tab, current_tab
    end
  end

  def tab_param
    params[:tab]
  end

  def with_tab_param(path, options = {})
    return path if tab_param.blank? || path.blank?

    uri = URI(path)
    query_params = Rack::Utils.parse_query(uri.query)
    query_params["tab"] = current_tab
    uri.query = query_params.to_query
    uri.to_s
  end

  def current_tab
    return nil if Current.user_schedule_tabs.empty?
    # Get the current tab from params or default to the first tab
    params[:tab] = tab_param || Current.user_schedule_tabs.first.id
    params[:tab]
  end

  def tab_filters(user_schedule_tab_id)
    schedule_tab = Current.user_schedule_tabs.find(user_schedule_tab_id).schedule_tab
    filters = {}
    filters = filters.merge(location_id_in: schedule_tab.location_ids) if schedule_tab.location_ids.any?
    filters = filters.merge(route_type_id_in: schedule_tab.route_type_ids) if schedule_tab.route_type_ids.any?
    filters
  end

  def tab_hidden_columns(user_schedule_tab_id)
    schedule_tab = Current.user_schedule_tabs.find(user_schedule_tab_id).schedule_tab
    schedule_tab.hidden_columns
  end

  def location_ids_param
    location_ids = [params[:location_id]].flatten.compact
    location_ids = location_ids.reject(&:empty?) if location_ids.all? { |id| id.is_a?(String) }
    location_ids
  end

  def route_type_ids_param
    route_type_ids = [params[:route_type_id]].flatten.compact
    route_type_ids = route_type_ids.reject(&:empty?) if route_type_ids.all? { |id| id.is_a?(String) }
    route_type_ids
  end

  def off_road_vehicles_by_date(date)
    schedule_maintenances = ScheduleMaintenance.where(date: date)
    off_road_vehicles = []
    schedule_maintenances.each do |schedule_maintenance|
      off_road_vehicles += schedule_maintenance.off_road_vehicles
    end
    off_road_vehicles
  end

  def double_booked_employees_by_date(date)
    employees = ScheduledEmployee.select(:employee_id).where(date: date).group(:employee_id).having("count(*) > 1")
    employees.pluck(:employee_id)
  end

  def double_booked_vehicles_by_date(date)
    vehicles = Schedule.select(:vehicle_id).where(date: date).group(:vehicle_id).having("count(*) > 1")
    vehicles.pluck(:vehicle_id)
  end

  def double_booked_employees_by_schedule(schedule)
    employees = ScheduledEmployee.select(:employee_id).where(date: schedule.date).group(:employee_id).having("count(*) > 1")
    employees.pluck(:employee_id)
  end

  def broadcast_schedule_change(selected_schedule, employee_ids, old_vehicle_id = 0)
    employee_schedules = ScheduledEmployee.where(employee_id: employee_ids, date: selected_schedule.date)
    vehicle_schedules = Schedule.where(vehicle_id: [selected_schedule.vehicle_id, old_vehicle_id], date: selected_schedule.date)
    schedules = Schedule.where(id: employee_schedules.pluck(:id)).or(Schedule.where(id: vehicle_schedules.pluck(:id)))
    double_booked_employees = double_booked_employees_by_schedule(selected_schedule)
    double_booked_vehicles = double_booked_vehicles_by_date(selected_schedule.date)
    off_road_vehicles = off_road_vehicles_by_date(selected_schedule.date)

    Rails.logger.debug "[Application][Controller][Concern][Schedule]: double_booked_vehicles: #{double_booked_vehicles}, vehicle_schedules: #{vehicle_schedules.pluck(:id)}"

    Turbo::StreamsChannel.broadcast_update_to(
      "schedule_#{selected_schedule.id}",
      target: "schedule_#{selected_schedule.id}_helper_number",
      partial: "schedules/helper_number", locals: {schedule: selected_schedule}
    )

    schedules.each do |schedule|
      Turbo::StreamsChannel.broadcast_update_to(
        "schedule_#{schedule.id}",
        target: "schedule_#{schedule.id}_vehicle_edit",
        partial: "schedules/vehicle/vehicle", locals: {schedule: schedule, off_road_vehicles: off_road_vehicles, double_booked_vehicles: double_booked_vehicles}
      )
      Turbo::StreamsChannel.broadcast_update_to(
        "schedule_#{schedule.id}",
        target: "schedule_#{schedule.id}_driver_edit",
        partial: "schedules/driver/driver", locals: {schedule: schedule, double_booked_employees: double_booked_employees}
      )
      Turbo::StreamsChannel.broadcast_update_to(
        "schedule_#{schedule.id}",
        target: "schedule_#{schedule.id}_helper_a_edit",
        partial: "schedules/helper_a/helper", locals: {schedule: schedule, double_booked_employees: double_booked_employees}
      )
      Turbo::StreamsChannel.broadcast_update_to(
        "schedule_#{schedule.id}",
        target: "schedule_#{schedule.id}_helper_b_edit",
        partial: "schedules/helper_b/helper", locals: {schedule: schedule, double_booked_employees: double_booked_employees}
      )
      Turbo::StreamsChannel.broadcast_update_to(
        "schedule_#{schedule.id}",
        target: "schedule_#{schedule.id}_helper_c_edit",
        partial: "schedules/helper_c/helper", locals: {schedule: schedule, double_booked_employees: double_booked_employees}
      )
    end
  end
end
