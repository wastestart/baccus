# frozen_string_literal: true

class Calendars::LargeRowsComponent < ApplicationComponent
  attr_reader :weeks, :display_month, :plan_occurrences

  def initialize(weeks:, display_month:, plan_occurrences:)
    @weeks = weeks
    @display_month = display_month
    @plan_occurrences = plan_occurrences
  end
end