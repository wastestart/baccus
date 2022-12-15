# frozen_string_literal: true

class Calendars::SmallRowsComponent < ApplicationComponent
  attr_reader :weeks, :display_month

  def initialize(weeks:, display_month:)
    @weeks = weeks
    @display_month = display_month
  end
end