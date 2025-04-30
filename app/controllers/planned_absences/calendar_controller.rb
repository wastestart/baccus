class PlannedAbsences::CalendarController < ApplicationController
  include CalendarConcern
  before_action :authenticate_user!
  before_action :set_calendar, only: [:index]
  before_action :set_route_types, only: [:index]

  def index
  end

  private

  def set_calendar
    year, month, location_id, route_type_id = calendar_params
    @calendar = AbsenceCalendar::Calendar.new(year, month, location_id: location_id, restricted_locations: current_user.restricted_locations, route_type_id: route_type_id)
  end

  def set_route_types
    @route_types = RouteType.where(active: true).order(:description)
  end
end
