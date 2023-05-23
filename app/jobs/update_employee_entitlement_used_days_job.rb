class UpdateEmployeeEntitlementUsedDaysJob < ApplicationJob
  sidekiq_options retry: false
  queue_as :default

  def perform
    Employee.where(active: true, agency: false).each do |employee|
      employee.calculate_entitlement_period_used_days
    end
  end
end
