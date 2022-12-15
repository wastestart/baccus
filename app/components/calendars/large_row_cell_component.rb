# frozen_string_literal: true

class Calendars::LargeRowCellComponent < ApplicationComponent
  attr_reader :date, :display_month

  def initialize(date:, display_month:)
    @date = date
    @display_month = display_month
  end

  def background_class
    if date.month == display_month 
      "relative bg-white py-2 px-3"
    else
      "relative bg-gray-50 py-2 px-3 text-gray-500"
    end
  end

  def date_class 
    date == Time.zone.today ? "flex h-6 w-6 items-center justify-center rounded-full bg-indigo-600 font-semibold text-white" : ""
  end

  def day
    date.day
  end
end
