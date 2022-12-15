# frozen_string_literal: true

class Calendars::ScheduleSummaryComponent < ApplicationComponent
  attr_reader :date, :count

  def initialize(date:, count:)
    @date = date
    @count = count
  end
end
