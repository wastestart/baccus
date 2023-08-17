class PlannedAbsences::CalendarController < ApplicationController
  include CalendarConcern
  before_action :authenticate_user!
  before_action :set_calendar, only: [:index]

  def index
  end

  private

  def set_calendar
    year, month, location_id = calendar_params
    @calendar = AbsenceCalendar::Calendar.new(year, month, location_id: location_id, restricted_locations: current_user.restricted_locations)
  end
end
