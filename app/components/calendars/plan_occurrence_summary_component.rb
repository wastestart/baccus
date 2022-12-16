# frozen_string_literal: true

class Calendars::PlanOccurrenceSummaryComponent < ApplicationComponent
  attr_reader :date, :count, :modified, :exceptions

  def initialize(date:, count:, modified:, exceptions:)
    @date = date
    @count = count
    @modified = modified
    @exceptions = exceptions
  end
end
