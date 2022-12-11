class PlanOccurrencesController < ApplicationController
  before_action :set_plan_occurrence, only: %i[ show edit update destroy ]

  # GET /plan_occurrences or /plan_occurrences.json
  def index
    @query, page = ransack_query(PlanOccurrence.includes(:plan), "plans.name asc", {active_eq: 1})

    @query.date_eq = Date.today if @query.date_eq.blank?

    @pagy, @plan_occurrences = pagy(@query.result, page: page)
  end

  # GET /plan_occurrences/1 or /plan_occurrences/1.json
  def show
  end

  # GET /plan_occurrences/new
  def new
    @plan_occurrence = PlanOccurrence.new
  end

  # GET /plan_occurrences/1/edit
  def edit
  end

  # POST /plan_occurrences or /plan_occurrences.json
  def create
    @plan_occurrence = PlanOccurrence.new(plan_occurrence_params)

    respond_to do |format|
      if @plan_occurrence.save
        format.html { redirect_to plan_occurrence_url(@plan_occurrence), notice: "Plan occurrence was successfully created." }
        format.json { render :show, status: :created, location: @plan_occurrence }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @plan_occurrence.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /plan_occurrences/1 or /plan_occurrences/1.json
  def update
    respond_to do |format|
      if @plan_occurrence.update(plan_occurrence_params)
        format.html { redirect_to plan_occurrence_url(@plan_occurrence), notice: "Plan occurrence was successfully updated." }
        format.json { render :show, status: :ok, location: @plan_occurrence }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @plan_occurrence.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /plan_occurrences/1 or /plan_occurrences/1.json
  def destroy
    @plan_occurrence.destroy

    respond_to do |format|
      format.html { redirect_to plan_occurrences_url, notice: "Plan occurrence was successfully destroyed." }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_plan_occurrence
      @plan_occurrence = PlanOccurrence.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def plan_occurrence_params
      params.require(:plan_occurrence).permit(:vehicle_id, :driver_id, :helper_a_id, :helper_b_id, :helper_c_id, :active, :date, :plan_id, :notes, :adhoc, :name)
    end
end
