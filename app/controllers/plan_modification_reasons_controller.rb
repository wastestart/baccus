class PlanModificationReasonsController < ApplicationController
  before_action :authenticate_user!
  before_action :authenticate_admin!
  before_action :set_plan_modification_reason, only: %i[ show edit update destroy ]

  # GET /plan_modification_reasons or /plan_modification_reasons.json
  def index
    @query, page = ransack_query(PlanModificationReason, "description asc", {active_eq: 1})

    @pagy, @plan_modification_reasons = pagy(@query.result, page: page)        
  end

  # GET /plan_modification_reasons/new
  def new
    @plan_modification_reason = PlanModificationReason.new
  end

  # GET /plan_modification_reasons/1/edit
  def edit
  end

  # POST /plan_modification_reasons or /plan_modification_reasons.json
  def create
    @plan_modification_reason = PlanModificationReason.new(plan_modification_reason_params)

    respond_to do |format|
      if @plan_modification_reason.save
        format.html { redirect_to plan_modification_reasons_path, notice: "Plan modification reason was successfully created." }
        format.json { render :show, status: :created, location: @plan_modification_reason }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @plan_modification_reason.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /plan_modification_reasons/1 or /plan_modification_reasons/1.json
  def update
    respond_to do |format|
      if @plan_modification_reason.update(plan_modification_reason_params)
        format.html { redirect_to plan_modification_reasons_path, notice: "Plan modification reason was successfully updated." }
        format.json { render :show, status: :ok, location: @plan_modification_reason }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @plan_modification_reason.errors, status: :unprocessable_entity }
      end
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_plan_modification_reason
      @plan_modification_reason = PlanModificationReason.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def plan_modification_reason_params
      params.require(:plan_modification_reason).permit(:description, :overrideable, :active)
    end
end
