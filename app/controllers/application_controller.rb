class ApplicationController < ActionController::Base
  include Pagy::Backend
  include SetCurrentRequestDetails
  before_action :set_paper_trail_whodunnit
  before_action :configure_permitted_parameters, if: :devise_controller?
  before_action :authenticate_read_only_user!
  before_action :authenticate_report_viewer!
  before_action :authenticate_employee_only!

  protected

  def authenticate_admin!
    redirect_to root_path unless current_user.admin
  end

  def authenticate_employee_only!
    return if current_user.nil?
    return unless current_user.employee_only
    return if request.fullpath.starts_with?("/booking")
    return if request.fullpath == destroy_user_session_path

    redirect_to bookings_path
  end

  def authenticate_read_only_user!
    return if current_user.nil?
    return unless current_user.read_only
    return if request.fullpath.starts_with?(read_only_schedules_path)
    return if request.fullpath == destroy_user_session_path
    return if request.fullpath.starts_with?(reports_path) && current_user.report_viewer
    return if request.fullpath.starts_with?("/report_section") && current_user.report_viewer
    return if request.fullpath.starts_with?(office_rosters_path)

    redirect_to read_only_schedules_path if current_user.read_only
  end

  def authenticate_report_viewer!
    return if current_user.nil?
    return unless current_user.report_viewer
    return if request.fullpath.starts_with?(reports_path)
    return if request.fullpath.starts_with?("/report_section")
    return if request.fullpath == destroy_user_session_path
    return if request.fullpath.starts_with?(read_only_schedules_path) && current_user.read_only
    return if request.fullpath.starts_with?(office_rosters_path) && current_user.read_only
    redirect_to reports_path if current_user.report_viewer
  end

  def configure_permitted_parameters
    devise_parameter_sanitizer.permit(:sign_up, keys: [:name, :admin])
    devise_parameter_sanitizer.permit(:accept_invitation, keys: [:name])
  end

  def ransack_query(model, default_sort = "", default_filters = {}, cache_filter_exclusions = [], tab = nil)
    page = current_page(tab)

    params[:query] = {} if params[:query].nil?

    apply_sort_to_ransack_params(default_sort, tab)

    apply_query_to_ransack_params(default_filters, cache_filter_exclusions, tab)

    # this can be expanded to have default filters applied to all queries
    # e.g.  query = model.column_names.include?("organisation_id") ? model.where(organisation_id: current_user.current_organisation.id) : model
    query = if model.column_names.include?("location_id") && current_user.has_restricted_locations?
      model.where(location_id: current_user.restricted_locations)
    else
      model
    end

    ransack_query = query.ransack(params[:query])

    [ransack_query, page]
  end

  def after_invite_path_for(resource)
    users_path
  end

  private

  def current_page(tab = nil)
    # update kredis hash with current page if user has changed page then return current page from kredis hash or default to 1
    page_key = search_hash_key("page", tab)
    current_user.index_settings.update(page_key => params[:page]) if params[:page].present?
    current_user.index_settings[page_key] || 1
  end

  def apply_sort_to_ransack_params(default_sort, tab = nil)
    # update kredis hash with current sort if user has changed sort then return sort from kredis hash or default to default_sort
    sort_key = search_hash_key("sort", tab)
    current_user.index_settings.update(sort_key => params[:query][:s]) if params[:query][:s].present?
    params[:query][:s] = current_user.index_settings[sort_key] || default_sort
  end

  def apply_query_to_ransack_params(default_filters, cache_filter_exclusions, tab = nil)
    # update kredis hash with current query if user has changed query then return query from kredis hash and apply any default filters
    params[:query].each do |key, value|
      next if key == "s"
      query_key = search_hash_key(key, tab)
      current_user.index_searches.update(query_key => value)
      Rails.logger.debug "🚀🚀🚀 [Application][Controller][Cache]: query_key: #{query_key}, value: #{value} 🚀🚀🚀"
    end

    current_user.index_searches.keys.each do |key|
      query_key = search_query_key_from_hash_key(key, tab)
      Rails.logger.debug "🚀🚀🚀 [Application][Controller][Fetch]: key: #{key}, query_key: #{query_key} 🚀🚀🚀"
      next if query_key.nil?
      next if cache_filter_exclusions.include?(query_key)
      params[:query][query_key] = current_user.index_searches[key] if params[:query][query_key].nil?
    end

    default_filters.each do |key, value|
      params[:query][key] = value if params[:query][key].nil?
    end
  end

  def search_hash_key(name, tab = nil)
    full_path = request.fullpath.split("?")
    session_path = full_path.first.split("/")
    tab_suffix = tab.present? ? "_tab_#{tab}" : ""
    "#{session_path.second_to_last}_#{session_path.last.remove(".xlsx")}#{tab_suffix}_#{name}"
  end

  def search_query_key_from_hash_key(hash_key, tab = nil)
    base_key = search_hash_key("", tab)
    return nil unless hash_key.start_with?(base_key)

    hash_key.split(base_key).last
  end
end
