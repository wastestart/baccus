# frozen_string_literal: true

class Calendars::PlanOccurrenceSummaryComponent < ApplicationComponent
  attr_reader :date, :count, :modified

  def initialize(date:, count:, modified:)
    @date = date
    @count = count
    @modified = modified
  end
end
