# frozen_string_literal: true

class Holidays::CreateEntitlementPeriodEmployeesFormComponent < ApplicationComponent
  attr_reader :entitlement_period

  def initialize(entitlement_period)
    @entitlement_period = entitlement_period
  end
end
