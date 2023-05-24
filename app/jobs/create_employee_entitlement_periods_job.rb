class CreateEmployeeEntitlementPeriodsJob < ApplicationJob
  sidekiq_options retry: false
  queue_as :default

  def perform(employment_period_id)
    Employee.where(agency: false, active: true).each do |employee|
      employee.create_entitlement_period(employment_period_id)
    end
  end
end
