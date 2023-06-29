class EmployeeEntitlementPeriodsController < ApplicationController
  include EmployeeConcern
  before_action :authenticate_user!
  before_action :set_employee_entitlement_period, only: %i[edit update]

  # GET /employee_entitlement_periods or /employee_entitlement_periods.json
  def index
    @employee_entitlement_periods = EmployeeEntitlementPeriod.includes(:entitlement_period).where(employee: @employee).all.order("entitlement_periods.start_date DESC")
    respond_to do |format|
      format.html
      format.xlsx { render xlsx: "index", template: "shared/index", locals: {results: @employee_entitlement_periods}, filename: "employees_entilement_period-#{Time.zone.now.to_date}" }
    end
  end

  # GET /employee_entitlement_periods/1/edit
  def edit
  end

  # POST /employee_entitlement_periods or /employee_entitlement_periods.json
  def create
    @employee.create_entitlement_period(params[:employee_entitlement_period][:entitlement_period_id])
    redirect_to employee_path(@employee, params: {tab: "holidays"})
  end

  # PATCH/PUT /employee_entitlement_periods/1 or /employee_entitlement_periods/1.json
  def update
    respond_to do |format|
      if @employee_entitlement_period.update(employee_entitlement_period_params)
        format.html { redirect_to employee_path(@employee, params: {tab: "holidays"}), notice: "Employee entitlement period was successfully updated." }
        format.json { render :show, status: :ok, location: @employee_entitlement_period }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @employee_entitlement_period.errors, status: :unprocessable_entity }
        format.turbo_stream { render turbo_stream: turbo_stream.replace("employee-entitlement-period-form", partial: "form", locals: {employee: @employee, employee_entitlement_period: @employee_entitlement_period}), status: :unprocessable_entity }   
      end
    end
  end

  private

  # Use callbacks to share common setup or constraints between actions.
  def set_employee_entitlement_period
    @employee_entitlement_period = EmployeeEntitlementPeriod.find(params[:id])
  end

  # Only allow a list of trusted parameters through.
  def employee_entitlement_period_params
    params.require(:employee_entitlement_period).permit(:employee_id, :entitlement_period_id, :contract_holiday_days, :annual_holiday_entitlement, :used_days, :carried_forward,
      employee_entitlement_period_extras_attributes: [:id, :extra_holiday_entitlement_reason_id, :days, :notes, :_destroy])
  end
end
