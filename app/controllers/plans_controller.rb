class PlansController < ApplicationController
  before_action :authenticate_user!
  before_action :set_plan, only: %i[show edit update]

  # GET /plans or /plans.json
  def index
    @query, page = ransack_query(Plan.eager_load(:waste_type, :route_type, :driver, :vehicle, :frequency_type, :location), "name asc", {active_eq: 1})

    @pagy, @plans = pagy(@query.result, page: page)
  end

  # GET /plans/1 or /plans/1.json
  def show
  end

  # GET /plans/new
  def new
    @plan = Plan.new
  end

  # GET /plans/1/edit
  def edit
  end

  # POST /plans or /plans.json
  def create
    @plan = Plan.new(plan_params)

    respond_to do |format|
      if @plan.save
        format.html { redirect_to plans_path, notice: "Plan was successfully created." }
        format.json { render :show, status: :created, location: @plan }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @plan.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /plans/1 or /plans/1.json
  def update
    respond_to do |format|
      if @plan.update(plan_params)
        format.html { redirect_to plans_path, notice: "Plan was successfully updated." }
        format.json { render :show, status: :ok, location: @plan }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @plan.errors, status: :unprocessable_entity }
      end
    end
  end

  private

  # Use callbacks to share common setup or constraints between actions.
  def set_plan
    @plan = Plan.find(params[:id])
  end

  # Only allow a list of trusted parameters through.
  def plan_params
    params.require(:plan).permit(:name, :route_type_id, :waste_type_id, :location_id, :vehicle_id, :driver_id, :helper_a_id, :helper_b_id, :helper_c_id, :active, :frequency_type_id, :start_date, :end_date, :position, :helper_number, :start_description, :tipping_description, :no_employee_type_restriction)
  end
end
