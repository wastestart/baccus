class HolidayWarnLevelsController < ApplicationController
  include HolidayEnabledFlipperConcern
  before_action :authenticate_user!
  before_action :authenticate_admin!
  before_action :set_holiday_warn_level, only: %i[ show edit update destroy ]

  # GET /holiday_warn_levels or /holiday_warn_levels.json
  def index
    @query, page = ransack_query(HolidayWarnLevel.includes(:location), "locations.name asc", {active_eq: 1})

    @pagy, @holiday_warn_levels = pagy(@query.result, page: page)       
  end

  # GET /holiday_warn_levels/new
  def new
    @holiday_warn_level = HolidayWarnLevel.new
  end

  # GET /holiday_warn_levels/1/edit
  def edit
  end

  # POST /holiday_warn_levels or /holiday_warn_levels.json
  def create
    @holiday_warn_level = HolidayWarnLevel.new(holiday_warn_level_params)

    respond_to do |format|
      if @holiday_warn_level.save
        format.html { redirect_to holiday_warn_levels_path, notice: "Holiday warn level was successfully created." }
        format.json { render :show, status: :created, location: @holiday_warn_level }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @holiday_warn_level.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /holiday_warn_levels/1 or /holiday_warn_levels/1.json
  def update
    respond_to do |format|
      if @holiday_warn_level.update(holiday_warn_level_params)
        format.html { redirect_to holiday_warn_levels_path, notice: "Holiday warn level was successfully updated." }
        format.json { render :show, status: :ok, location: @holiday_warn_level }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @holiday_warn_level.errors, status: :unprocessable_entity }
      end
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_holiday_warn_level
      @holiday_warn_level = HolidayWarnLevel.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def holiday_warn_level_params
      params.require(:holiday_warn_level).permit(:location_id, :employee_role_id, :warn_level, :stop_level, :overridable, :active)
    end
end
