class Employees::EntitlementsController < ApplicationController
  include EmployeeConcern
  before_action :authenticate_user!

  def index
  end

  def update
    respond_to do |format|
      if @employee.update(employee_params)
        format.html { redirect_to employee_path(@employee, params: {tab: "holidays"}), notice: "Employee was successfully updated." }
        format.json { render :show, status: :ok, location: @employee }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @employee.errors, status: :unprocessable_entity }
        format.turbo_stream { render turbo_stream: turbo_stream.replace('employee-holiday-form', partial: 'form', locals: { employee: @employee }) }
      end
    end    
  end

  def edit
  end

  private 

  # Only allow a list of trusted parameters through.
  def employee_params
    params.require(:employee).permit(:contract_holiday_days,
                                     employee_extra_entitlements_attributes: [:id, :extra_holiday_entitlement_reason_id, :days, :notes, :_destroy])
  end  
end
