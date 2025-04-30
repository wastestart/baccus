# frozen_string_literal: true

module CalendarConcern
  extend ActiveSupport::Concern

  included do
    before_action :set_locations
  end

  def calendar_params
    key = search_hash_key("location_id")
    year_key = search_hash_key("year")
    month_key = search_hash_key("month")
    route_type_key = search_hash_key("route_type_id")

    location_id = if params.has_key?(:location_id)
      params[:location_id].to_i
    else
      current_user.index_searches[key].to_i
    end
    current_user.index_searches.update(key => location_id)

    route_type_id = if params.has_key?(:route_type_id)
      params[:route_type_id].to_i
    else
      current_user.index_searches[route_type_key].to_i
    end
    current_user.index_searches.update(route_type_key => route_type_id)

    param_year = params[:date][:year].to_i if params[:date].present?
    param_month = params[:date][:month].to_i if params[:date].present?
    param_year = current_user.index_searches[year_key].to_i if param_year.nil? && current_user.index_searches[year_key].present?
    param_month = current_user.index_searches[month_key].to_i if param_month.nil? && current_user.index_searches[month_key].present?
    current_user.index_searches.update(year_key => param_year) if param_year.present?
    current_user.index_searches.update(month_key => param_month) if param_month.present?
    month = param_month || Time.zone.today.month
    year = param_year || Time.zone.today.year
    [year, month, location_id, route_type_id]
  end

  private

  def set_locations
    @locations = Location.where(active: true).order(:name)
    @locations = @locations.where(id: current_user.restricted_locations) if current_user.present? && current_user.has_restricted_locations?
  end
end
