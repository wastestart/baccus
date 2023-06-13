class Employees::HolidayRequestsController < ApplicationController
  include EmployeeConcern
  before_action :authenticate_user!
  before_action :set_holiday_request, only: %i[ edit update ]

  def index
    query = HolidayRequest.includes(:holiday_request_status, :duty_type).where(employee_id: @employee.id)

    @query, page = ransack_query(query, "start_date")

    @pagy, @holiday_requests = pagy(@query.result, page: page)
  end

  def new
    @holiday_request = HolidayRequest.new
    @holiday_request.employee_id = @employee.id
  end

  def edit
  end

  def update
    respond_to do |format|
      if @holiday_request.update(holiday_request_params)
        format.html { redirect_to employee_path(@employee, {tab: "requests"}),  notice: "Holiday Request was successfully created." }
        format.json { render :show, status: :created, location: @holiday_request }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @holiday_request.errors, status: :unprocessable_entity }
        format.turbo_stream { render turbo_stream: turbo_stream.replace('holiday-request-form', partial: 'form', locals: {holiday_request: @holiday_request, employee: @employee}), status: :unprocessable_entity }        
      end
    end        
  end

  def create
    @holiday_request = HolidayRequest.new(holiday_request_params)
    @holiday_request.employee_id = @employee.id
    @holiday_request.holiday_request_status_id = HolidayRequestStatus::PENDING

    respond_to do |format|
      if @holiday_request.save
        format.html { redirect_to employee_path(@employee, {tab: "requests"}),  notice: "Holiday Request was successfully created." }
        format.json { render :show, status: :created, location: @holiday_request }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @holiday_request.errors, status: :unprocessable_entity }
        format.turbo_stream { render turbo_stream: turbo_stream.replace('holiday-request-form', partial: 'form', locals: {holiday_request: @holiday_request, employee: @employee}), status: :unprocessable_entity }        
      end
    end    
  end
  
  private

    def set_holiday_request
      @holiday_request = HolidayRequest.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def holiday_request_params
      params.require(:holiday_request).permit(:employee_id, :duty_type_id, :start_date, :end_date, :start_half_day, :end_half_day, :employee_notes, :supervisor_notes, :declined_notes, :holiday_request_id)
    end    
end
