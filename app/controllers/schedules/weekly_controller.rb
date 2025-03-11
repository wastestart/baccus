class Schedules::WeeklyController < ApplicationController
  include ScheduleConcern
  before_action :authenticate_user!

  def index
    tab_filters = current_tab.present? ? tab_filters(current_tab) : {}
    tab_filters = tab_filters.merge({active_eq: 1})
    @query, _page = ransack_query(Schedule.eager_load(:vehicle, :driver, :helper_a, :helper_b, :helper_c, plan_occurrence: [plan: :waste_type]), "name asc", tab_filters, ["plan_occurrence_plan_route_type_id_eq"])

    @query.date_eq = Date.today if @query.date_eq.blank?
    start_date = @query.date_eq
    @schedules = @query.result

    @query.date_eq = start_date + 1.days
    @schedules_1 = @query.result
    @query.date_eq = start_date + 2.days
    @schedules_2 = @query.result
    @query.date_eq = start_date + 3.days
    @schedules_3 = @query.result
    @query.date_eq = start_date + 4.days
    @schedules_4 = @query.result
    @query.date_eq = start_date + 5.days
    @schedules_5 = @query.result
    @query.date_eq = start_date + 6.days
    @schedules_6 = @query.result
    @query.date_eq = start_date

    all_positions = @schedules.map { |s| s.position } + @schedules_1.map { |s| s.position } + @schedules_2.map { |s| s.position } + @schedules_3.map { |s| s.position } + @schedules_4.map { |s| s.position } + @schedules_5.map { |s| s.position } + @schedules_6.map { |s| s.position }

    @rows = all_positions.uniq

    # Set the current tab for the view
    @current_tab = current_tab

    @filtered_locations = @query.location_id_in || [@query.location_id_eq].compact
    @filtered_route_types = @query.route_type_id_in || [@query.route_type_id_eq].compact
  end
end
