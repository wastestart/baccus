# frozen_string_literal: true

class Calendars::LargeRowsComponent < ApplicationComponent
  attr_reader :calendar, :weeks, :display_month

  def initialize(calendar)
    @calendar = calendar
    @weeks = calendar.week_split
    @display_month = calendar.month
  end

  def plan_occurrences
    return nil unless @calendar.respond_to?(:plan_occurrences)
    @calendar.plan_occurrences
  end

  def time_logs
    return nil unless @calendar.respond_to?(:time_logs)
    @calendar.time_logs
  end

  def schedules
    return nil unless @calendar.respond_to?(:schedules)
    @calendar.schedules
  end

  def absences?
    @calendar.respond_to?(:absences)
  end

  def absences_for_date(date)
    return nil unless absences?
    @calendar.absences_for_date(date)
  end

  def previous_absences_for_date(date, index)
    return nil if index.zero?
    @calendar.absences_for_date(date - 1.day)
  end
end