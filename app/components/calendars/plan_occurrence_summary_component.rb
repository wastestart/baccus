# frozen_string_literal: true

class Calendars::PlanOccurrenceSummaryComponent < ApplicationComponent
  attr_reader :date, :count, :modified, :exceptions, :driver_count, :vehicle_count, :helper_exception_count

  def initialize(date:, count:, modified:, exceptions:, driver_count: 0, vehicle_count: 0, helper_exception_count: 0)
    @date = date
    @count = count
    @modified = modified
    @exceptions = exceptions
    @driver_count = driver_count
    @vehicle_count = vehicle_count
    @helper_exception_count = helper_exception_count    
  end
end
