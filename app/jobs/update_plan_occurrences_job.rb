class UpdatePlanOccurrencesJob < ApplicationJob
  sidekiq_options retry: false
  queue_as :default

  def perform(*args)
    Plan.update_plan_occurrences
  end
end
