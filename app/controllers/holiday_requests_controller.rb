class HolidayRequestsController < ApplicationController
  include HolidayEnabledFlipperConcern
  before_action :authenticate_user!
  before_action :set_holiday_request, only: %i[edit update]

  # GET /holiday_requests or /holiday_requests.json
  def index
    query = HolidayRequest.pending.eager_load(:duty_type, employee: [:location])
    query = query.where("employees.location_id IN (?)", current_user.restricted_locations) if current_user.has_restricted_locations?

    @query, page = ransack_query(query, "start_date")

    @pagy, @holiday_requests = pagy(@query.result, page: page)
  end

  # GET /holiday_requests/new
  def new
    @holiday_request = HolidayRequest.new
  end

  # GET /holiday_requests/1/edit
  def edit
  end

  # POST /holiday_requests or /holiday_requests.json
  def create
    @holiday_request = HolidayRequest.new(holiday_request_params)
    @holiday_request.holiday_request_status_id = HolidayRequestStatus::PENDING

    respond_to do |format|
      if @holiday_request.save
        format.html { redirect_to holiday_requests_path, notice: "Holiday request was successfully created." }
        format.json { render :show, status: :created, location: @holiday_request }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @holiday_request.errors, status: :unprocessable_entity }
        format.turbo_stream { render turbo_stream: turbo_stream.replace("holiday-request-form", partial: "form", locals: {holiday_request: @holiday_request}), status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /holiday_requests/1 or /holiday_requests/1.json
  def update
    respond_to do |format|
      if @holiday_request.update(holiday_request_params)
        format.html { redirect_to holiday_requests_path, notice: "Holiday request was successfully updated." }
        format.json { render :show, status: :ok, location: @holiday_request }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @holiday_request.errors, status: :unprocessable_entity }
        format.turbo_stream { render turbo_stream: turbo_stream.replace("holiday-request-form", partial: "form", locals: {holiday_request: @holiday_request}), status: :unprocessable_entity }
      end
    end
  end

  private

  # Use callbacks to share common setup or constraints between actions.
  def set_holiday_request
    @holiday_request = HolidayRequest.find(params[:id])
  end

  # Only allow a list of trusted parameters through.
  def holiday_request_params
    params.require(:holiday_request).permit(:employee_id, :duty_type_id, :start_date, :end_date, :start_half_day, :end_half_day, :employee_notes, :supervisor_notes, :declined_notes, :holiday_request_id)
  end
end
