class PlanOccurrencesController < ApplicationController
  before_action :authenticate_user!
  before_action :set_plan_occurrence, only: %i[edit update]

  # GET /plan_occurrences or /plan_occurrences.json
  def index
    @query, page = ransack_query(PlanOccurrence.eager_load(:location, :plan_modification_reason, :vehicle, :driver, :helper_a, :helper_b, :helper_c, :trainee, :schedule, plan: [:waste_type, :vehicle, :driver, :helper_a, :helper_b, :helper_c]), "plans.name asc", {active_eq: 1})

    @query.date_eq = Date.today if @query.date_eq.blank?

    @pagy, @plan_occurrences = pagy(@query.result, page: page)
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
        format.html { redirect_to plan_occurrences_path, notice: "Plan occurrence was successfully created." }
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
        format.html { redirect_to plan_occurrences_path, notice: "Plan occurrence was successfully updated." }
        format.json { render :show, status: :ok, location: @plan_occurrence }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @plan_occurrence.errors, status: :unprocessable_entity }
        format.turbo_stream { render turbo_stream: turbo_stream.replace("plan-occurrence-form", partial: "form", locals: {plan_occurrence: @plan_occurrence}), status: :unprocessable_entity }
      end
    end
  end

  private

  # Use callbacks to share common setup or constraints between actions.
  def set_plan_occurrence
    @plan_occurrence = PlanOccurrence.find(params[:id])
  end

  # Only allow a list of trusted parameters through.
  def plan_occurrence_params
    params.require(:plan_occurrence).permit(:location_id, :vehicle_id, :driver_id, :helper_a_id, :helper_b_id, :helper_c_id, :trainee_id, :active, :date, :plan_id, :notes, :adhoc, :name, :plan_modification_reason_id, :helper_number)
  end
end
