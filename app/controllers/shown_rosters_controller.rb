class ShownRostersController < ApplicationController
  layout :set_layout
  def index
    @rosters = Roster.where(show: true, active: true).order(:position)
    @redirect = params[:redirect]
  end

  private

  def set_layout
    if current_user.read_only
      "application_restricted"
    else
      "application"
    end
  end
end
