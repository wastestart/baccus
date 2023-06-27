class EntitlementPeriodEmployeesController < ApplicationController
  include HolidayEnabledFlipperConcern
  before_action :authenticate_user!

  def index
    query = EmployeeEntitlementPeriod.eager_load(:entitlement_period, employee: [:location])
    entitlement_period_id = EntitlementPeriod.order(start_date: :desc).first.id
    @query, page = ransack_query(query, "employee_id desc", {entitlement_period_id_eq: entitlement_period_id})

    @pagy, @emplyoee_entitlement_periods = pagy(@query.result, page: page)
  end
end
