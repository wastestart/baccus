# frozen_string_literal: true

class Calendars::TimeLogSummaryComponent < ApplicationComponent
  attr_reader :date, :count, :complete, :incomplete, :id

  def initialize(id:, date:, count:, complete:)
    @id = id
    @date = date
    @count = count
    @complete = complete
    @incomplete = count.to_i - complete.to_i
  end
end
