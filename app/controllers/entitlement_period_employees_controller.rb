class EntitlementPeriodEmployeesController < ApplicationController
  include HolidayEnabledFlipperConcern
  before_action :authenticate_user!

  def index
    query = EmployeeEntitlementPeriod.eager_load(:entitlement_period, employee: [:location])
    entitlement_period_id = EntitlementPeriod.order(start_date: :desc).first.id
    query = query.where("employees.location_id IN (?)", current_user.restricted_locations) if current_user.has_restricted_locations?
    @query, page = ransack_query(query, "employee_id desc", {entitlement_period_id_eq: entitlement_period_id, employee_active_eq: 1})

    @pagy, @emplyoee_entitlement_periods = pagy(@query.result, page: page)

    respond_to do |format|
      format.html
      format.xlsx { render xlsx: "index", template: "shared/index", locals: {results: @query.result}, filename: "employees_entilement_period-#{Time.zone.now.to_date}" }
    end
  end
end
