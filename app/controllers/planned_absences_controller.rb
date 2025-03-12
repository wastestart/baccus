class PlannedAbsencesController < ApplicationController
  include EmployeeConcern
  include DateParamsConcern
  include ScheduleConcern
  before_action :authenticate_user!
  before_action :set_planned_absence, only: %i[edit update]
  before_action :set_new_url, only: %i[new create]
  before_action :set_edit_url, only: %i[edit update]

  # GET /planned_absences or /planned_absences.json
  def index
    query = PlannedAbsence.eager_load(:plan_occurrence_exceptions, :schedule_exceptions, :duty_type, employee: [:location])
    query = query.where(employee_id: @employee.id) if @employee.present?
    query = query.where("employees.location_id IN (?)", current_user.restricted_locations) if current_user.has_restricted_locations?
    @query, page = ransack_query(query, "start_date desc", {active_eq: 1})

    @pagy, @planned_absences = pagy(@query.result, page: page)
  end

  # GET /planned_absences/new
  def new
    @calendar_planned_absence_id = params[:calendar_planned_absence_id]
    @planned_absence = PlannedAbsence.new(start_date: @date, end_date: @date)
    @planned_absence.employee_id = @employee.id if @employee.present?
  end

  # GET /planned_absences/1/edit
  def edit
  end

  # POST /planned_absences or /planned_absences.json
  def create
    @planned_absence = PlannedAbsence.new(planned_absence_params)

    @planned_absence.adjustments.each do |adjustment|
      adjustment.employee_id = @planned_absence.employee_id
    end

    respond_to do |format|
      if @planned_absence.save
        format.html { redirect_to save_redirect_path, notice: "Planned absence was successfully created." }
        format.json { render :show, status: :created, location: @planned_absence }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @planned_absence.errors, status: :unprocessable_entity }
        format.turbo_stream { render turbo_stream: turbo_stream.replace("planned-absence-form", partial: "form", locals: {planned_absence: @planned_absence, url: @url}), status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /planned_absences/1 or /planned_absences/1.json
  def update
    respond_to do |format|
      if @planned_absence.update(planned_absence_params)
        format.html { redirect_to save_redirect_path, notice: "Planned absence was successfully updated." }
        format.json { render :show, status: :ok, location: @planned_absence }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @planned_absence.errors, status: :unprocessable_entity }
        format.turbo_stream { render turbo_stream: turbo_stream.replace("planned-absence-form", partial: "form", locals: {planned_absence: @planned_absence, url: @url}), status: :unprocessable_entity }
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
    params.require(:planned_absence).permit(:employee_id, :duty_type_id, :start_date, :end_date, :notes, :active, :start_half_day, :end_half_day,
      adjustments_attributes: [:id, :employee_id, :date, :adjustment_reason_id, :amount, :details, :spoke_to, :_destroy])
  end

  def save_redirect_path
    if @employee.present?
      employee_path(@employee, {tab: "absences"})
    elsif params[:date_id].present?
      with_tab_param(schedules_path)
    elsif params[:calendar_planned_absence_id].present?
      calendar_planned_absences_path
    else
      planned_absences_path
    end
  end

  def set_new_url
    @date = date_from_date_id
    @url = if @employee.present?
      employee_planned_absences_path(@employee)
    elsif @date.present?
      date_planned_absences_path(params[:date_id])
    elsif @calendar_planned_absence_id.present?
      calendar_planned_absence_planned_absences_path(@calendar_planned_absence_id)
    else
      planned_absences_path
    end
  end

  def set_edit_url
    @url = if @employee.present?
      employee_planned_absence_path(@employee, @planned_absence)
    elsif params[:date_id].present?
      date_planned_absence_path(params[:date_id], @planned_absence)
    elsif params[:calendar_planned_absence_id].present?
      calendar_planned_absence_planned_absence_path(params[:calendar_planned_absence_id], @planned_absence)
    else
      planned_absence_path(@planned_absence)
    end
  end
end
