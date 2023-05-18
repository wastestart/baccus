class DutyTypesController < ApplicationController
  before_action :authenticate_user!
  before_action :authenticate_admin!
  before_action :set_duty_type, only: %i[ edit update destroy show ]

  # GET /duty_types or /duty_types.json
  def index
    @query, page = ransack_query(DutyType, "description asc", {active_eq: 1})

    @pagy, @duty_types = pagy(@query.result, page: page)    
  end

  # GET /duty_types/new
  def new
    @duty_type = DutyType.new
  end

  # GET /duty_types/1/edit
  def edit
  end

  def show
  end

  # POST /duty_types or /duty_types.json
  def create
    @duty_type = DutyType.new(duty_type_params)

    respond_to do |format|
      if @duty_type.save
        format.html { redirect_to duty_types_path, notice: "Duty type was successfully created." }
        format.json { render :show, status: :created, location: @duty_type }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @duty_type.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /duty_types/1 or /duty_types/1.json
  def update
    respond_to do |format|
      if @duty_type.update(duty_type_params)
        format.html { redirect_to duty_types_path, notice: "Duty type was successfully updated." }
        format.json { render :show, status: :ok, location: @duty_type }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @duty_type.errors, status: :unprocessable_entity }
      end
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_duty_type
      @duty_type = DutyType.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def duty_type_params
      params.require(:duty_type).permit(:description, :report_missing_adjustment, :working, :authorised, :holiday_entitlement, :active, :default_adjustment_reason_id, :exclude_time_log_exception_report, payroll_groups: [])
    end
end
