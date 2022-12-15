# frozen_string_literal: true

class Calendars::SmallRowCellComponent < ApplicationComponent
  attr_reader :date, :display_month

  def initialize(date:, display_month:)
    @date = date
    @display_month = display_month
  end

  def background_class
    if date.month == display_month 
      "bg-white"
    else
      "bg-gray-50 "
    end
  end

  def day
    date.day
  end
end
