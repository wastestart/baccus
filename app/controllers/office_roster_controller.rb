class OfficeRosterController < ApplicationController
  def edit
    @office_rosters = OfficeRoster.all.order(:name)
    @redirect = params[:redirect]
  end
end
