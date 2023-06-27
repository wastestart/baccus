class BuildEntitlementPeriodCarryOverEmployeesController < ApplicationController
  include HolidayEnabledFlipperConcern
  before_action :authenticate_user!
  before_action :authenticate_admin!
  before_action :set_entitlement_period, only: %i[edit update]

  def edit
  end

  def update
    redirect_to entitlement_periods_path, notice: "Entitlement period carry over update has started."
    UpdateEmployeeCarryForwardEntitlementPeriodsJob.perform_later(@entitlement_period.id)
  end

  private

  def set_entitlement_period
    @entitlement_period = EntitlementPeriod.find(params[:id])
  end
end
