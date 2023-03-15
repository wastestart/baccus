# frozen_string_literal: true

class Calendars::SmallRowsComponent < ApplicationComponent
  attr_reader :calendar, :weeks, :display_month

  def initialize(calendar)
    @calendar = calendar
    @weeks = calendar.week_split
    @display_month = calendar.month
  end
end