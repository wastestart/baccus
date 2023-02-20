class PlannedAbsenceExceptionsController < ApplicationController
  before_action :authenticate_user!

  def index
    planned_absence_id = params[:planned_absence_id]
    @planned_absence = PlannedAbsence.eager_load(plan_occurrence_exceptions: [plan_occurrence: [:plan]], schedule_exceptions: [:schedule]).find_by(id: planned_absence_id)
  end
end
