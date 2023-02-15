class SchedulesController < ApplicationController
  before_action :authenticate_user!
  before_action :set_schedule, only: %i[ show edit update ]

  # GET /schedules or /schedules.json
  def index
    @query, page = ransack_query(Schedule.eager_load(:vehicle, :driver, :helper_a, :helper_b, :helper_c, :trainee, plan_occurrence: [plan: :waste_type], schedule_exceptions: [:planned_absence]), "name asc", {active_eq: 1})

    @query.date_eq = Date.today if @query.date_eq.blank?

    @pagy, @schedules = pagy(@query.result, page: page)    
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
        format.turbo_stream { render turbo_stream: turbo_stream.replace('schedule-form', partial: 'form', locals: {schedule: @schedule}), status: :unprocessable_entity }                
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
        format.turbo_stream { render turbo_stream: turbo_stream.replace('schedule-form', partial: 'form', locals: {schedule: @schedule}), status: :unprocessable_entity }        
      end
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_schedule
      @schedule = Schedule.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def schedule_params
      params.require(:schedule).permit(:plan_occurrence_id, :location_id, :vehicle_id, :driver_id, :helper_a_id, :helper_b_id, :helper_c_id, :trainee_id, :date, :notes, :active, :adhoc, :name, :plan_modification_reason_id, :schedule_weighings_total, :schedule_weighings_count, :helper_number)
    end
end
