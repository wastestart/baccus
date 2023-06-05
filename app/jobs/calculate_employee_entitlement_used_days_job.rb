class CalculateEmployeeEntitlementUsedDaysJob < ApplicationJob
  sidekiq_options retry: false
  queue_as :default

  def perform(employee_id)
    employee = Employee.find(employee_id)
    employee.calculate_entitlement_period_used_days    
  end
end