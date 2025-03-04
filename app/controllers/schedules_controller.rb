class SchedulesController < ApplicationController
  include ScheduleConcern
  before_action :authenticate_user!
  before_action :set_schedule, only: %i[show edit update]

  # GET /schedules or /schedules.json
  def index
    @query, page = ransack_query(Schedule.includes(:time_logs).eager_load(:vehicle, :location, :waste_type, :driver, :helper_a, :helper_b, :helper_c, :trainee, plan_occurrence: [plan: :waste_type], schedule_exceptions: [:planned_absence]), "name asc", {active_eq: 1}, ["plan_occurrence_plan_route_type_id_eq"])

    @query.date_eq = Date.today if @query.date_eq.blank?

    @pagy, @schedules = pagy(@query.result, page: page)

    set_maintenance_paths
    @off_road_vehicles = off_road_vehicles_by_date(@query.date_eq)
    @double_booked_employees = double_booked_employees_by_date(@query.date_eq)
    @double_booked_vehicles = double_booked_vehicles_by_date(@query.date_eq)
    @refresh_interval = Organisation.first.refresh_interval
  end

  # GET /schedules/1 or /schedules/1.json
  def show
  end

  # GET /schedules/new
  def new
    @schedule = Schedule.new(date: params[:date])
  end

  # GET /schedules/1/edit
  def edit
  end

  # POST /schedules or /schedules.json
  def create
    @schedule = Schedule.new(schedule_params)
    @schedule.adhoc = true

    respond_to do |format|
      if @schedule.save
        format.html { redirect_to schedules_path, notice: "Schedule was successfully created." }
        format.json { render :show, status: :created, location: @schedule }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @schedule.errors, status: :unprocessable_entity }
        format.turbo_stream { render turbo_stream: turbo_stream.replace("schedule-form", partial: "form", locals: {schedule: @schedule}), status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /schedules/1 or /schedules/1.json
  def update
    respond_to do |format|
      if @schedule.update(schedule_params)
        format.html { redirect_to schedules_path, notice: "Schedule was successfully updated." }
        format.json { render :show, status: :created, location: @schedule }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @schedule.errors, status: :unprocessable_entity }
        format.turbo_stream { render turbo_stream: turbo_stream.replace("schedule-form", partial: "form", locals: {schedule: @schedule}), status: :unprocessable_entity }
      end
    end
  end

  private

  # Use callbacks to share common setup or constraints between actions.
  def set_schedule
    @schedule = Schedule.find(params[:id])
    @off_road_vehicles = off_road_vehicles_by_date(@schedule.date)
    @double_booked_employees = double_booked_employees_by_schedule(@schedule)
  end

  # Only allow a list of trusted parameters through.
  def schedule_params
    params.require(:schedule).permit(:plan_occurrence_id, :location_id, :vehicle_id, :driver_id, :helper_a_id, :helper_b_id, :helper_c_id, :trainee_id, :date,
      :notes, :active, :adhoc, :name, :plan_modification_reason_id, :schedule_weighings_total, :schedule_weighings_count,
      :helper_number, :waste_type_id, :route_type_id, :position, :start_description, :tipping_description)
  end

  def set_maintenance_paths
    @maintenance_paths = []
    location_id = @query.location_id_eq
    date = @query.date_eq
    locations = if location_id.present?
      Location.where(id: location_id).order(:name)
    else
      Location.where(active: true).order(:name)
    end
    locations = locations.where(id: current_user.restricted_locations) if current_user.has_restricted_locations?
    locations.each do |location|
      schedule_maintenance = ScheduleMaintenance.find_by(location_id: location.id, date: date)
      @maintenance_paths << if schedule_maintenance.present?
        {title: "#{location.name} Maintenance Details", path: edit_schedule_maintenance_path(schedule_maintenance)}
      else
        {title: "#{location.name} Maintenance Details", path: new_schedule_maintenance_path(date: date, location_id: location.id)}
      end
    end
  end
end
