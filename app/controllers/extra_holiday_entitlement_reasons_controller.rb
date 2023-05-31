class ExtraHolidayEntitlementReasonsController < ApplicationController
  include HolidayEnabledFlipperConcern
  before_action :authenticate_user!
  before_action :authenticate_admin!
  before_action :set_extra_holiday_entitlement_reason, only: %i[ edit update ]

  # GET /extra_holiday_entitlement_reasons or /extra_holiday_entitlement_reasons.json
  def index
    @query, page = ransack_query(ExtraHolidayEntitlementReason, "description asc", {active_eq: 1})

    @pagy, @extra_holiday_entitlement_reasons = pagy(@query.result, page: page)    
  end

  # GET /extra_holiday_entitlement_reasons/new
  def new
    @extra_holiday_entitlement_reason = ExtraHolidayEntitlementReason.new
  end

  # GET /extra_holiday_entitlement_reasons/1/edit
  def edit
  end

  # POST /extra_holiday_entitlement_reasons or /extra_holiday_entitlement_reasons.json
  def create
    @extra_holiday_entitlement_reason = ExtraHolidayEntitlementReason.new(extra_holiday_entitlement_reason_params)

    respond_to do |format|
      if @extra_holiday_entitlement_reason.save
        format.html { redirect_to extra_holiday_entitlement_reasons_path, notice: "Extra holiday entitlement reason was successfully created." }
        format.json { render :show, status: :created, location: @extra_holiday_entitlement_reason }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @extra_holiday_entitlement_reason.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /extra_holiday_entitlement_reasons/1 or /extra_holiday_entitlement_reasons/1.json
  def update
    respond_to do |format|
      if @extra_holiday_entitlement_reason.update(extra_holiday_entitlement_reason_params)
        format.html { redirect_to extra_holiday_entitlement_reasons_path, notice: "Extra holiday entitlement reason was successfully updated." }
        format.json { render :show, status: :ok, location: @extra_holiday_entitlement_reason }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @extra_holiday_entitlement_reason.errors, status: :unprocessable_entity }
      end
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_extra_holiday_entitlement_reason
      @extra_holiday_entitlement_reason = ExtraHolidayEntitlementReason.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def extra_holiday_entitlement_reason_params
      params.require(:extra_holiday_entitlement_reason).permit(:description, :default_days, :active)
    end
end
