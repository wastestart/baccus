# This is called when the user clicks Create Schedules... from the Plan Occurrences page and the schedules page
class BatchSchedulesController < ApplicationController
  include ScheduleConcern
  before_action :authenticate_user!

  def new
    @start_date = params[:date].present? ? Date.parse(params[:date]) : Date.today + 1.days
    @end_date = params[:end_date].present? ? Date.parse(params[:end_date]) : @start_date + 1.weeks
    @location_id = params[:location_id].present? ? params[:location_id] : nil
    @open = params[:open].present? ? params[:open] : "schedules"
  end

  def edit
    @date = params[:date].present? ? Date.parse(params[:date]) : Date.today
    location_ids = location_ids_param
    route_type_ids = route_type_ids_param
    @locations = Location.where(id: location_ids)
    @route_types = RouteType.where(id: route_type_ids)
    query = Schedule.eager_load(:vehicle, :waste_type, :driver, :helper_a, :helper_b, :helper_c, plan_occurrence: [plan: :waste_type]).where(date: @date, active: true)
    query = query.where(location_id: location_ids) if location_ids.present?
    query = query.where(location_id: current_user.restricted_locations) if current_user.has_restricted_locations?
    query = query.where(route_type_id: route_type_ids) if route_type_ids.present?
    @schedules = query.order("schedules.position")
    set_select_options
  end

  def create
    open = params[:new_batch_schedule][:open].present? ? params[:new_batch_schedule][:open] : "schedules"
    start_date = Date.parse(params[:new_batch_schedule][:start_date])
    end_date = Date.parse(params[:new_batch_schedule][:end_date])
    location_ids = params[:new_batch_schedule][:location_id]
    location_ids = location_ids.flatten.reject(&:empty?) if location_ids.present? && location_ids.is_a?(Array)

    route_type_ids = params[:new_batch_schedule][:route_type_id].present? ? params[:new_batch_schedule][:route_type_id] : nil
    route_type_ids = route_type_ids.flatten.reject(&:empty?) if route_type_ids.present? && route_type_ids.is_a?(Array)

    CreateSchedulesFromPlanOccurrencesJob.perform_now(start_date, location_ids, route_type_ids)

    if end_date > start_date
      (start_date + 1.days).upto(end_date) do |date|
        CreateSchedulesFromPlanOccurrencesJob.perform_later(date, location_ids, route_type_ids)
      end
    end

    if open == "plan_occurrences"
      redirect_to plan_occurrences_path
    else
      redirect_to with_tab_param(schedules_path(params: {query: {date_eq: start_date}}))
    end
  end

  private

  # do this once here as it's used in the detail form and the form is rendered multiple times
  def set_select_options
    vehicle_ids = @schedules.map { |s| s.vehicle_id }
    plan_modification_ids = @schedules.map { |s| s.plan_modification_reason_id }
    driver_ids = @schedules.map { |s| s.driver_id }
    helper_a_ids = @schedules.map { |s| s.helper_a_id }
    helper_b_ids = @schedules.map { |s| s.helper_b_id }
    helper_c_ids = @schedules.map { |s| s.helper_c_id }
    vehicles = Vehicle.where(active: true)
    vehicles = vehicles.where(location_id: current_user.restricted_locations) if current_user.has_restricted_locations?
    @vehicles_for_select = vehicles.or(Vehicle.where(id: vehicle_ids)).order(:registration_no).map { |v| [v.registration_no, v.id] }
    @plan_modification_reasons_for_select = PlanModificationReason.where(active: true).or(PlanModificationReason.where(id: plan_modification_ids)).order(:description).map { |p| [p.description, p.id] }
    employees = Employee.where(active: true)
    employees = employees.where(location_id: current_user.restricted_locations) if current_user.has_restricted_locations?
    @employees_for_select = employees.or(Employee.where(id: driver_ids)).or(Employee.where(id: helper_a_ids)).or(Employee.where(id: helper_b_ids)).or(Employee.where(id: helper_c_ids)).order(:last_name).map { |e| [e.name, e.id] }
  end
end
