class EntitlementPeriodsController < ApplicationController
  include HolidayEnabledFlipperConcern
  before_action :authenticate_user!
  before_action :authenticate_admin!
  before_action :set_entitlement_period, only: %i[ edit update build ]

  # GET /entitlement_periods or /entitlement_periods.json
  def index
    # do it this way to avoid any other notices for now
    @notice_from = notice
    @query, page = ransack_query(EntitlementPeriod, "start_date asc")

    @pagy, @entitlement_periods = pagy(@query.result, page: page)   
  end

  # GET /entitlement_periods/new
  def new
    @entitlement_period = EntitlementPeriod.new
  end

  # GET /entitlement_periods/1/edit
  def edit
  end

  # POST /entitlement_periods or /entitlement_periods.json
  def create
    @entitlement_period = EntitlementPeriod.new(entitlement_period_params)

    respond_to do |format|
      if @entitlement_period.save
        format.html { redirect_to entitlement_periods_path, notice: "Entitlement period was successfully created." }
        format.json { render :show, status: :created, location: @entitlement_period }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @entitlement_period.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /entitlement_periods/1 or /entitlement_periods/1.json
  def update
    respond_to do |format|
      if @entitlement_period.update(entitlement_period_params)
        format.html { redirect_to entitlement_periods_path, notice: "Entitlement period was successfully updated." }
        format.json { render :show, status: :ok, location: @entitlement_period }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @entitlement_period.errors, status: :unprocessable_entity }
      end
    end
  end

  def build
    redirect_to entitlement_periods_path, notice: "Entitlement period build was started."
    CreateEmployeeEntitlementPeriodsJob.perform_later(@entitlement_period.id)
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_entitlement_period
      @entitlement_period = EntitlementPeriod.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def entitlement_period_params
      params.require(:entitlement_period).permit(:start_date, :end_date)
    end
end
