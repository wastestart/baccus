class EmployeesController < ApplicationController
  before_action :authenticate_user!
  before_action :set_employee, only: %i[show edit update]

  # GET /employees or /employees.json
  def index
    @query, page = ransack_query(Employee.includes(:location, :employee_role), "last_name asc", {active_eq: 1})

    @pagy, @employees = pagy(@query.result, page: page)

    respond_to do |format|
      format.html
      format.xlsx { render xlsx: "index", template: "shared/index", locals: {results: @query.result}, filename: "employees-#{Time.zone.now.to_date}" }
    end
  end

  # GET /employees/1 or /employees/1.json
  def show
    @tab = params[:tab] || "details"
    @back_path = params[:back_path] || employees_path
  end

  # GET /employees/new
  def new
    @employee = Employee.new
  end

  # GET /employees/1/edit
  def edit
  end

  # POST /employees or /employees.json
  def create
    @employee = Employee.new(employee_params)

    respond_to do |format|
      if @employee.save
        format.html { redirect_to employees_path, notice: "Employee was successfully created." }
        format.json { render :show, status: :created, location: @employee }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @employee.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /employees/1 or /employees/1.json
  def update
    respond_to do |format|
      if @employee.update(employee_params)
        format.html { redirect_to employee_path(@employee), notice: "Employee was successfully updated." }
        format.json { render :show, status: :ok, location: @employee }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @employee.errors, status: :unprocessable_entity }
      end
    end
  end

  private

  # Use callbacks to share common setup or constraints between actions.
  def set_employee
    @employee = Employee.find(params[:id])
  end

  # Only allow a list of trusted parameters through.
  def employee_params
    params.require(:employee).permit(:contract_holiday_days, :monthly_bonus, :name, :payroll_no, :tel_no, :mobile_no, :work_no, :default_hours, :email, :location_id, :employee_role_id, :agency, :active, :include_saturday_as_workday, :employment_start_date, :employment_end_date, :timesheet_required, restricted_route_types: [])
  end
end
