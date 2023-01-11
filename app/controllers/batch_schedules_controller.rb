class BatchSchedulesController < ApplicationController
  before_action :authenticate_user!

  def edit
    @date = params[:date].present? ? Date.parse(params[:date]) : Date.today
    location_id = params[:location_id].present? ? params[:location_id] : nil
    @location = Location.find_by(id: location_id)
    query = Schedule.eager_load(:vehicle, :driver, :helper_a, :helper_b, :helper_c, plan_occurrence: [plan: :waste_type]).where(date: @date, active: true)
    query = query.where(location_id: @location.id) if @location.present?
    @schedules = query.order("plans.name asc")
    set_select_options
  end

  private
    # do this once here as it's used in the detail form and the form is rendered multiple times
    def set_select_options
      @vehicles_for_select = Vehicle.where(active: true).or(Vehicle.where(id: @schedules.pluck(:vehicle_id))).order(:registration_no).map{|v| [v.registration_no, v.id]}
      @plan_modification_reasons_for_select = PlanModificationReason.where(active: true).or(PlanModificationReason.where(id: @schedules.pluck(:plan_modification_reason_id))).order(:description).map{|p| [p.description, p.id]}
      @employees_for_select = Employee.where(active: true).or(Employee.where(id: @schedules.pluck(:driver_id))).or(Employee.where(id: @schedules.pluck(:helper_a_id))).or(Employee.where(id: @schedules.pluck(:helper_b_id))).or(Employee.where(id: @schedules.pluck(:helper_c_id))).order(:last_name).map{|e| [e.name, e.id]}   
    end   
end