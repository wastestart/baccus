# frozen_string_literal: true

class Calendars::ScheduleSummaryComponent < ApplicationComponent
  attr_reader :date, :count, :driver_count, :vehicle_count, :helper_exception_count, :exceptions_count

  def initialize(date:, count:, driver_count: 0, vehicle_count: 0, helper_exception_count: 0, exceptions_count: 0)
    @date = date
    @count = count
    @driver_count = driver_count
    @vehicle_count = vehicle_count
    @helper_exception_count = helper_exception_count
    @exceptions_count = exceptions_count
  end
end
