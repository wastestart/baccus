class BatchSchedulesController < ApplicationController
  before_action :authenticate_user!

  def edit
    @date = params[:date].present? ? Date.parse(params[:date]) : Date.today
    location_id = params[:location_id].present? ? params[:location_id] : nil
    route_type_id = params[:route_type_id].present? ? params[:route_type_id] : nil
    @location = Location.find_by(id: location_id)
    @route_type = RouteType.find_by(id: route_type_id)
    query = Schedule.eager_load(:vehicle, :driver, :helper_a, :helper_b, :helper_c, plan_occurrence: [plan: :waste_type]).where(date: @date, active: true)
    query = query.where(location_id: @location.id) if @location.present?
    query = query.where("plans.route_type_id = ?", route_type_id) if route_type_id.present?
    @schedules = query.order("schedules.position")
    set_select_options
  end

  private
    # do this once here as it's used in the detail form and the form is rendered multiple times
    def set_select_options
      vehicle_ids = @schedules.map {|s| s.vehicle_id}
      plan_modification_ids = @schedules.map {|s| s.plan_modification_reason_id}
      driver_ids = @schedules.map {|s| s.driver_id}
      helper_a_ids = @schedules.map {|s| s.helper_a_id}
      helper_b_ids = @schedules.map {|s| s.helper_b_id}
      helper_c_ids = @schedules.map {|s| s.helper_c_id}
      @vehicles_for_select = Vehicle.where(active: true).or(Vehicle.where(id: vehicle_ids)).order(:registration_no).map{|v| [v.registration_no, v.id]}
      @plan_modification_reasons_for_select = PlanModificationReason.where(active: true).or(PlanModificationReason.where(id: plan_modification_ids)).order(:description).map{|p| [p.description, p.id]}
      @employees_for_select = Employee.where(active: true).or(Employee.where(id: driver_ids)).or(Employee.where(id: helper_a_ids)).or(Employee.where(id: helper_b_ids)).or(Employee.where(id: helper_c_ids)).order(:last_name).map{|e| [e.name, e.id]}   
    end   
end