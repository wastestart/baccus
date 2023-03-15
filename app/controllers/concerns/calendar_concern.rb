
# frozen_string_literal: true

module CalendarConcern
  extend ActiveSupport::Concern

  def calendar_params
    key = search_hash_key("location_id")
    year_key = search_hash_key("year")
    month_key = search_hash_key("month")

    location_id = if params.has_key?(:location_id)
                        params[:location_id].to_i 
                   else
                        current_user.index_searches[key].to_i
                   end 
    current_user.index_searches.update(key =>  location_id)

    param_year = params[:date][:year].to_i if params[:date].present? 
    param_month = params[:date][:month].to_i if params[:date].present?
    param_year = current_user.index_searches[year_key].to_i if param_year.nil? && current_user.index_searches[year_key].present?
    param_month = current_user.index_searches[month_key].to_i if param_month.nil? && current_user.index_searches[month_key].present?
    current_user.index_searches.update(year_key =>  param_year) if param_year.present?
    current_user.index_searches.update(month_key =>  param_month) if param_month.present?  
    month = param_month || Time.zone.today.month
    year = param_year || Time.zone.today.year
    return year, month, location_id
  end
end
