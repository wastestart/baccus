class PlannedAbsencesController < ApplicationController
  before_action :authenticate_user!
  before_action :set_planned_absence, only: %i[ edit update ]

  # GET /planned_absences or /planned_absences.json
  def index
    @query, page = ransack_query(PlannedAbsence, "start_date desc", {active_eq: 1})

    @pagy, @planned_absences = pagy(@query.result, page: page)    
  end

  # GET /planned_absences/new
  def new
    @planned_absence = PlannedAbsence.new
  end

  # GET /planned_absences/1/edit
  def edit
  end

  # POST /planned_absences or /planned_absences.json
  def create
    @planned_absence = PlannedAbsence.new(planned_absence_params)

    respond_to do |format|
      if @planned_absence.save
        format.html { redirect_to planned_absences_path, notice: "Planned absence was successfully created." }
        format.json { render :show, status: :created, location: @planned_absence }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @planned_absence.errors, status: :unprocessable_entity }
        format.turbo_stream { render turbo_stream: turbo_stream.replace('planned-absence-form', partial: 'form', locals: {planned_absence: @planned_absence}), status: :unprocessable_entity }        
      end
    end
  end

  # PATCH/PUT /planned_absences/1 or /planned_absences/1.json
  def update
    respond_to do |format|
      if @planned_absence.update(planned_absence_params)
        format.html { redirect_to planned_absences_path, notice: "Planned absence was successfully updated." }
        format.json { render :show, status: :ok, location: @planned_absence }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @planned_absence.errors, status: :unprocessable_entity }
        format.turbo_stream { render turbo_stream: turbo_stream.replace('planned-absence-form', partial: 'form', locals: {planned_absence: @planned_absence}), status: :unprocessable_entity }                
      end
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_planned_absence
      @planned_absence = PlannedAbsence.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def planned_absence_params
      params.require(:planned_absence).permit(:employee_id, :duty_type_id, :start_date, :end_date, :notes, :active)
    end
end
