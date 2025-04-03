class RostersController < ApplicationController
  before_action :authenticate_user!
  def index
    @redirect = params[:redirect]
    @query, page = ransack_query(Roster, "position asc", {active_eq: 1})

    @pagy, @rosters = pagy(@query.result, page: page)
  end

  def edit
    @roster = Roster.find(params[:id])
    @redirect = params[:redirect]
  end

  def update
    @roster = Roster.find(params[:id])
    @roster.update(roster_params)
    head :ok
  end

  def create
    copy_roster = Roster.find(params[:copy_roster_id])
    @roster = Roster.new_as_copy(copy_roster)
    redirect_to edit_roster_path(@roster, redirect: params[:redirect])
  end

  private

  def roster_params
    params.require(:roster).permit(:description, :position, :show, :active)
  end
end
