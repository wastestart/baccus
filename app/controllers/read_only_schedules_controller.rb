class ReadOnlySchedulesController < ApplicationController
  layout "application_restricted"
  before_action :authenticate_user!

  def index
    @query, page = ransack_query(ReadOnlySchedule.includes(:time_logs).eager_load(:vehicle, :driver, :location, :helper_a, :helper_b, :helper_c, :trainee, :waste_type, plan_occurrence: [plan: :waste_type], schedule_exceptions: [:planned_absence]), "name asc", {active_eq: 1}, ["plan_occurrence_plan_route_type_id_eq"])

    @query.date_eq = Date.today if @query.date_eq.blank?

    @pagy, @read_only_schedules = pagy(@query.result, page: page)
  end
end
