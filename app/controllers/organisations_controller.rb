class OrganisationsController < ApplicationController
  before_action :authenticate_user!
  before_action :authenticate_admin!

  # GET /organisations/1/edit
  def edit
    @organisation = Organisation.first
  end

  def update
    @organisation = Organisation.first
    if @organisation.update(organisation_params)
      redirect_to calendar_index_path, notice: "Organisation was successfully updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private

  # Use callbacks to share common setup or constraints between actions.
  def set_organisation
    @organisation = Organisation.find(params[:id])
  end

  # Only allow a list of trusted parameters through.
  def organisation_params
    params.require(:organisation).permit(:name, :refresh_interval, :build_in_advance_weeks, :driver_employee_role_id, :helper_employee_role_id, :working_duty_type_id, :default_break_minutes, :trainee_employee_role_id, :trainee_duty_type_id)
  end
end
