class Schedules::HighlightsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_schedule, only: [:update]

  def update
    cell = params[:id]
    new_highlight(cell) if @schedule.highlights.none? { |h| h["cell"] == cell }

    update_cell = @schedule.highlights.find { |h| h["cell"] == cell || h[:cell] == cell }
    update_cell["highlight"] = params["highlight"]
    update_cell["notes"] = params["notes"]

    # This is supposed to be lightweight, update so we don't have to save the whole object
    # update_column will skip validations and callbacks
    @schedule.update_column(:highlights, @schedule.highlights)

    render json: @schedule.highlights, status: :ok
  end

  private

  def set_schedule
    @schedule = Schedule.find(params[:schedule_id])
  end

  def new_highlight(cell)
    @schedule.highlights << {cell: cell, notes: "", highlight: "0"}
  end
end
