class UpdateEmployeeCarryForwardEntitlementPeriodsJob < ApplicationJob
  sidekiq_options retry: false
  queue_as :default

  def perform(employment_period_id)
    Employee.where(agency: false, active: true).each do |employee|
      employee.update_entitlement_period_carry_over(employment_period_id)
    end
  end
end
