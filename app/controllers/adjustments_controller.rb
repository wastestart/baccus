class AdjustmentsController < ApplicationController
  include EmployeeConcern
  include DateParamsConcern
  before_action :authenticate_user!
  before_action :set_adjustment, only: %i[ show edit update destroy ]
  before_action :set_employee, only: %i[ index new create edit update destroy]
  before_action :set_new_url, only: %i[ new create ]
  before_action :set_edit_url, only: %i[ edit update ]

  # GET /adjustments or /adjustments.json
  def index
    query = Adjustment
    query = query.where(employee_id: @employee.id) if @employee.present?    
    @query, page = ransack_query(query, "date desc")

    @pagy, @adjustments = pagy(@query.result, page: page)
  end

  # GET /adjustments/new
  def new
    @date = date_from_date_id
    @adjustment = Adjustment.new(date: @date)
    @adjustment.employee_id = @employee.id if @employee.present?
    @url = case 
              when @employee.present? 
                employee_adjustments_path(@employee) 
              when params[:date_id].present?
                date_adjustments_path
              else
                adjustments_path    
              end
  end

  # GET /adjustments/1/edit
  def edit
  end

  # POST /adjustments or /adjustments.json
  def create
    @adjustment = Adjustment.new(adjustment_params)

    respond_to do |format|
      if @adjustment.save
        format.html { redirect_to save_redirect_path, notice: "Adjustment was successfully created." }
        format.json { render :show, status: :created, location: @adjustment }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @adjustment.errors, status: :unprocessable_entity }
        format.turbo_stream { render turbo_stream: turbo_stream.replace('adjustment-form', partial: 'form', locals: {adjustment: @adjustment, url: @url}), status: :unprocessable_entity }                
      end
    end
  end

  # PATCH/PUT /adjustments/1 or /adjustments/1.json
  def update
    respond_to do |format|
      if @adjustment.update(adjustment_params)
        format.html { redirect_to save_redirect_path, notice: "Adjustment was successfully updated." }
        format.json { render :show, status: :ok, location: @adjustment }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @adjustment.errors, status: :unprocessable_entity }
        format.turbo_stream { render turbo_stream: turbo_stream.replace('adjustment-form', partial: 'form', locals: {adjustment: @adjustment, url: @url}), status: :unprocessable_entity }                
      end
    end
  end

  # DELETE /adjustments/1 or /adjustments/1.json
  def destroy
    @adjustment.destroy

    respond_to do |format|
      format.html { redirect_to save_redirect_path, notice: "Adjustment was successfully destroyed." }
      format.json { head :no_content }
    end
  end

  def amount_field
    @adjustment_reason = AdjustmentReason.find(params[:adjustment_reason_id])
    respond_to do |format|
      format.turbo_stream 
    end
  end
  private
    # Use callbacks to share common setup or constraints between actions.
    def set_adjustment
      @adjustment = Adjustment.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def adjustment_params
      params.require(:adjustment).permit(:employee_id, :adjustment_reason_id, :date, :amount, :details, :spoke_to)
    end

    def save_redirect_path 
      case 
        when @employee.present?  
          employee_path(@employee, {tab: "adjustments"})
        when params[:date_id].present?
          schedules_path
        else
          adjustments_path
      end
    end    

    def set_edit_url
      @url = case 
              when @employee.present? 
                employee_adjustment_path(@employee, @adjustment)
              when params[:date_id].present?
                date_adjustment_path(params[:date_id], @adjustment)
              else 
                adjustment_path(@adjustment)    
              end
    end

    def set_new_url
      @url = case 
                when @employee.present? 
                  employee_adjustments_path(@employee) 
                when params[:date_id].present?
                  date_adjustments_path
                else
                  adjustments_path    
                end
    end
end
