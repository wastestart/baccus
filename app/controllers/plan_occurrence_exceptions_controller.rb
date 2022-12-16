class PlanOccurrenceExceptionsController < ApplicationController
  before_action :authenticate_user!

  def index
    @plan_occurrence = PlanOccurrence.find(params[:plan_occurrence_id])
    @plan_occurrence_exceptions = @plan_occurrence.plan_occurrence_exceptions.includes(planned_absence: [:duty_type, :employee])
  end
end
