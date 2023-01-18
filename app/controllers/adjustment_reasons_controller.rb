class AdjustmentReasonsController < ApplicationController
  before_action :authenticate_user!
  before_action :authenticate_admin!, except: %i[ show ]
  before_action :set_adjustment_reason, only: %i[ show edit update destroy ]

  # GET /adjustment_reasons or /adjustment_reasons.json
  def index
    @query, page = ransack_query(AdjustmentReason.includes(:adjustment_type), "description asc", {active_eq: 1})

    @pagy, @adjustment_reasons = pagy(@query.result, page: page)    
  end

  # GET /adjustment_reasons/new
  def new
    @adjustment_reason = AdjustmentReason.new
  end

  # GET /adjustment_reasons/1/edit
  def edit
  end

  # GET /adjustment_reasons/1 or /adjustment_reasons/1.jsonß
  def show 
  end

  # POST /adjustment_reasons or /adjustment_reasons.json
  def create
    @adjustment_reason = AdjustmentReason.new(adjustment_reason_params)

    respond_to do |format|
      if @adjustment_reason.save
        format.html { redirect_to adjustment_reasons_path, notice: "Adjustment reason was successfully created." }
        format.json { render :show, status: :created, location: @adjustment_reason }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @adjustment_reason.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /adjustment_reasons/1 or /adjustment_reasons/1.json
  def update
    respond_to do |format|
      if @adjustment_reason.update(adjustment_reason_params)
        format.html { redirect_to adjustment_reasons_path, notice: "Adjustment reason was successfully updated." }
        format.json { render :show, status: :ok, location: @adjustment_reason }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @adjustment_reason.errors, status: :unprocessable_entity }
      end
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_adjustment_reason
      @adjustment_reason = AdjustmentReason.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def adjustment_reason_params
      params.require(:adjustment_reason).permit(:description, :adjustment_type_id, :amount, :active)
    end
end
