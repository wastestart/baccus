class Employees::HolidaysController < ApplicationController
  include EmployeeConcern
  before_action :authenticate_user!
  before_action :authenticate_user!
  before_action :set_holiday, only: %i[ edit update ]

  # GET /holidays/new
  def new
    @calendar_holiday_id = params[:calendar_holiday_id]
    @holiday = Holiday.new
    @holiday.employee_id = @employee.id
  end

  # GET /holidays/1/edit
  def edit
  end

  # POST /holidays or /holidays.json
  def create
    @holiday = Holiday.new(holiday_params)
    @holiday.employee_id = @employee.id  

    respond_to do |format|
      if @holiday.save
        format.html { 
          @employee.calculate_entitlement_period_used_days
          redirect_to employee_path(@employee, {tab: "holidays"}),  notice: "Holiday was successfully created." 
        }
        format.json { render :show, status: :created, location: @holiday }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @holiday.errors, status: :unprocessable_entity }
        format.turbo_stream { render turbo_stream: turbo_stream.replace('holiday-form', partial: 'form', locals: {holiday: @holiday, employee: @employee}), status: :unprocessable_entity }        
      end
    end
  end

  # PATCH/PUT /holidays/1 or /holidays/1.json
  def update
    respond_to do |format|
      if @holiday.update(holiday_params)
        format.html { 
          @employee.calculate_entitlement_period_used_days
          redirect_to employee_path(@employee, {tab: "holidays"}), notice: "Holiday was successfully updated." 
        }
        format.json { render :show, status: :ok, location: @holiday }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @holiday.errors, status: :unprocessable_entity }
        format.turbo_stream { render turbo_stream: turbo_stream.replace('holiday-form', partial: 'form', locals: {holiday: @holiday, employee: @employee}), status: :unprocessable_entity }                
      end
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_holiday
      @holiday = Holiday.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def holiday_params
      params.require(:holiday).permit(:employee_id, :duty_type_id, :start_date, :end_date, :notes, :active, :start_half_day, :end_half_day)
    end
end
