# frozen_string_literal: true

class Calendars::LargeRowsComponent < ApplicationComponent
  attr_reader :weeks, :display_month, :plan_occurrences, :time_logs, :schedules

  def initialize(weeks:, display_month:, plan_occurrences:, time_logs:, schedules:)
    @weeks = weeks
    @display_month = display_month
    @plan_occurrences = plan_occurrences
    @time_logs = time_logs
    @schedules = schedules
  end
end