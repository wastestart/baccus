class EmployeeRolesController < ApplicationController
  before_action :authenticate_user!
  before_action :authenticate_admin!
  before_action :set_employee_role, only: %i[ show edit update destroy ]

  # GET /employee_roles or /employee_roles.json
  def index
    @employee_roles = EmployeeRole.where(active: true).order(:description)
  end

  # GET /employee_roles/1/edit
  def edit
  end

  def create
    @employee_role = EmployeeRole.new(employee_role_params)
  
    respond_to do |format|
      if @employee_role.save
        format.turbo_stream
      else
        format.turbo_stream { render turbo_stream: turbo_stream.replace("#{helpers.dom_id(@employee_role)}_form", partial: "form", locals: { employee_role: @employee_role }) }
      end
    end
  end
  
  def update
    respond_to do |format|
      if @employee_role.update(employee_role_params)
        format.turbo_stream
      else
        format.turbo_stream { render turbo_stream: turbo_stream.replace("#{helpers.dom_id(@employee_role)}_form", partial: "form", locals: { employee_role: @employee_role }) }
      end
    end
  end
    
  private
    # Use callbacks to share common setup or constraints between actions.
    def set_employee_role
      @employee_role = EmployeeRole.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def employee_role_params
      params.require(:employee_role).permit(:description, :active)
    end
end
