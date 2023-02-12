class PublicHolidaysController < ApplicationController
  before_action :authenticate_user!
  before_action :authenticate_admin!
  before_action :set_public_holiday, only: %i[ show edit update destroy ]

  # GET /public_holidays or /public_holidays.json
  def index
    @query, page = ransack_query(PublicHoliday, "date desc", {active_eq: 1})

    @pagy, @public_holidays = pagy(@query.result, page: page)
  end

  # GET /public_holidays/new
  def new
    @public_holiday = PublicHoliday.new
  end

  # GET /public_holidays/1/edit
  def edit
  end

  # POST /public_holidays or /public_holidays.json
  def create
    @public_holiday = PublicHoliday.new(public_holiday_params)

    respond_to do |format|
      if @public_holiday.save
        format.html { redirect_to public_holidays_path, notice: "Public holiday was successfully created." }
        format.json { render :show, status: :created, location: @public_holiday }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @public_holiday.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /public_holidays/1 or /public_holidays/1.json
  def update
    respond_to do |format|
      if @public_holiday.update(public_holiday_params)
        format.html { redirect_to public_holidays_path, notice: "Public holiday was successfully updated." }
        format.json { render :show, status: :ok, location: @public_holiday }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @public_holiday.errors, status: :unprocessable_entity }
      end
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_public_holiday
      @public_holiday = PublicHoliday.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def public_holiday_params
      params.require(:public_holiday).permit(:description, :date, :active)
    end
end
