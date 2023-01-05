class UpdatePlanOccurrencesJob < ApplicationJob
  sidekiq_options retry: false
  queue_as :default

  def perform(plan_id)
    plan = Plan.find(plan_id)
    plan.update_plan_occurrences
  end
end
