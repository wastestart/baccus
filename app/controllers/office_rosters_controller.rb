class OfficeRostersController < ApplicationController
  layout :set_layout

  before_action :set_redirect

  def index
    @office_rosters = OfficeRoster.all.order(:name)
  end

  def update
    @office_roster = OfficeRoster.find(params[:id])
    respond_to do |format|
      if @office_roster.update(office_roster_params)
        format.html { redirect_to office_rosters_path(redirect: @redirect), notice: "Office roster updated successfully" }
        format.turbo_stream { head :ok }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.turbo_stream { head :unprocessable_entity }
      end
    end
  end

  def create
    @office_roster = OfficeRoster.new
    @office_roster.save
    redirect_to edit_office_roster_path(redirect: @redirect), notice: "Office roster created successfully"
  end

  def destroy
    @office_roster = OfficeRoster.find(params[:id])
    @office_roster.destroy
    redirect_to edit_office_roster_path(redirect: @redirect), notice: "Office roster deleted successfully"
  end

  private

  def office_roster_params
    params.require(:office_roster).permit(:name, :name_color, :monday_text, :tuesday_text, :wednesday_text, :thursday_text, :friday_text, :saturday_text, :sunday_text,
      :monday_color, :tuesday_color, :wednesday_color, :thursday_color, :friday_color, :saturday_color, :sunday_color)
  end

  def set_layout
    if current_user.read_only
      "application_restricted"
    else
      "application"
    end
  end

  def set_redirect
    @redirect = params[:redirect]
  end
end
