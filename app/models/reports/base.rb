class Reports::Base
  include ActiveModel::Model

  def self.param_location(params)
    Location.find_by(id: params[:report_parameters][:location_id]) if params[:report_parameters]
  end

  def self.param_route_type(params)
    RouteType.find_by(id: params[:report_parameters][:route_type_id]) if params[:report_parameters]
  end

  def self.param_location_ids(params)
    location_ids = [params[:report_parameters][:location_id]].compact.flatten
    location_ids.flatten.reject(&:empty?) if location_ids.is_a?(Array) && location_ids.all? { |id| id.is_a?(String) }
    location_ids
  end

  def self.param_route_type_ids(params)
    route_type_ids = [params[:report_parameters][:route_type_id]].compact.flatten
    route_type_ids.flatten.reject(&:empty?) if route_type_ids.is_a?(Array) && route_type_ids.all? { |id| id.is_a?(String) }
    route_type_ids
  end

  def self.param_year(params)
    params[:date][:year].to_i
  end

  def self.param_month(params)
    params[:date][:month].to_i
  end

  def self.param_date(params)
    params[:report_parameters][:date].to_date
  end

  def self.param_include_agency(params)
    params[:report_parameters][:include_agency] == "true"
  end

  def self.param_all(params)
    params[:report_parameters][:all] == "true"
  end

  def self.month_start_date(params)
    Date.new(param_year(params), param_month(params), 1)
  end

  def self.month_end_date(params)
    month_start_date(params).end_of_month
  end
end
